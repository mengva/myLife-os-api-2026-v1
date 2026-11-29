import { Request, Response } from "express";
import { validationResult, ValidationChain } from "express-validator";
import {
  activitySchemaCreate,
  activitySchemaSearch,
} from "./validate";
import { prisma } from "../../prisma";

async function runValidations(req: Request, validations: ValidationChain[]) {
  await Promise.all(validations.map((validation) => validation.run(req)));
  return validationResult(req);
}

export const createActivityController = async (req: Request, res: Response) => {
  try {
    const errors = await runValidations(req, activitySchemaCreate);
    if (!errors.isEmpty()) {
      return res.status(400).json({
        status: "error",
        messages: errors.array().map((e) => e.msg),
      });
    }

    const {
      title,
      description,
      location,
      startAt,
      endAt,
      isAllDay,
      categoryId,
      color,
    } = req.body;

    const normalizedIsAllDay = isAllDay ?? false;
    const normalizedCategoryId =
      categoryId !== undefined && categoryId !== null && categoryId !== ""
        ? Number(categoryId)
        : undefined;

    // Verify category belongs to current user if provided
    if (normalizedCategoryId !== undefined && !Number.isNaN(normalizedCategoryId)) {
      const category = await prisma.activityCategory.findFirst({
        where: {
          id: normalizedCategoryId,
          userId: req.tokenPayload?.id,
        },
      });

      if (!category) {
        return res.status(404).json({
          status: "error",
          message: "Category not found or does not belong to user",
        });
      }
    }

    const now = new Date();

    const result = await prisma.$transaction(async (tx) => {
      const activity = await tx.activity.create({
        data: {
          title,
          description,
          location,
          startAt: startAt ? new Date(startAt) : now,
          endAt: endAt ? new Date(endAt) : now,
          isAllDay: normalizedIsAllDay,
          color,
          isCompleted: false,
          userId: req.tokenPayload!.id,
          categoryId: normalizedCategoryId,
        },
      });

      // Audit log
      await tx.auditLog.create({
        data: {
          userId: req.tokenPayload!.id,
          action: "CREATE",
          entity: "Activity",
          entityId: activity.id,
          newData: { title: activity.title, categoryId: activity.categoryId },
        },
      });

      return res.status(201).json({ status: "success", data: activity });
    });

    return result;

  } catch (error: any) {
    console.error("Create activity error:", error);
    return res.status(500).json({
      status: "error",
      message: error.message || "Failed to create activity",
    });
  }
};

export const getActivitiesController = async (req: Request, res: Response) => {
  try {
    const errors = await runValidations(req, activitySchemaSearch);
    if (!errors.isEmpty()) {
      return res.status(400).json({
        status: "error",
        messages: errors.array().map((e) => e.msg),
      });
    }

    const { search, status = "all", categoryId, startDate, endDate } = req.query as {
      search?: string;
      status?: "all" | "pending" | "done";
      categoryId?: string;
      startDate?: string | Date;
      endDate?: string | Date;
    };

    const userId = req.tokenPayload!.id;
    const where: any = { userId };

    // Filter by category (convert string query param to number if Prisma `id` is Int)
    if (categoryId) {
      const parsedCategoryId = Number(categoryId);
      where.categoryId = Number.isNaN(parsedCategoryId) ? categoryId : parsedCategoryId;
    }

    // Filter by status
    if (status === "pending") {
      where.isCompleted = false;
    } else if (status === "done") {
      where.isCompleted = true;
    }

    // Filter by date range
    if (startDate || endDate) {
      where.startAt = {};
      if (startDate) {
        where.startAt.gte = new Date(startDate);
      }
      if (endDate) {
        where.startAt.lte = new Date(endDate);
      }
    }

    // Search
    if (search) {
      where.title = {
        contains: search,
        mode: "insensitive" as const,
      };
    }

    const activities = await prisma.activity.findMany({
      where,
      include: {
        category: {
          select: {
            id: true,
            name: true,
            color: true,
          },
        },
      },
      orderBy: { startAt: "desc" },
    });

    return res.status(200).json({ status: "success", data: activities });
  } catch (error: any) {
    console.error("Get activities error:", error);
    return res.status(500).json({
      status: "error",
      message: error.message || "Failed to fetch activities",
    });
  }
};
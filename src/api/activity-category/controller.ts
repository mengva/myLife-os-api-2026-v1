import { Request, Response } from "express";
import { validationResult, ValidationChain } from "express-validator";
import {
  activityCategorySchemaCreate,
  activityCategorySchemaUpdate,
  activityCategorySchemaSearch,
  activityCategorySchemaToggleActive,
} from "./validate";
import { prisma } from "../../prisma";
import { AuditAction } from "@prisma/client";

async function runValidations(req: Request, validations: ValidationChain[]) {
  await Promise.all(validations.map((validation) => validation.run(req)));
  return validationResult(req);
}
export const createActivityCategoryController = async (req: Request, res: Response) => {
  try {
    const errors = await runValidations(req, activityCategorySchemaCreate);
    if (!errors.isEmpty()) {
      return res.status(400).json({
        status: "error",
        messages: errors.array().map((e: any) => e.msg),
      });
    }

    const { name, icon, color, sortOrder, isActive } = req.body;

    const result = await prisma.$transaction(async (tx) => {
      const activityCategory = await tx.activityCategory.create({
        data: {
          name,
          icon: icon || undefined,
          color: color || undefined,
          sortOrder: sortOrder !== undefined ? sortOrder : 0,
          isActive: isActive !== undefined ? isActive : true,
          userId: req.tokenPayload!.id,
        },
      });

      // Audit log
      await tx.auditLog.create({
        data: {
          userId: req.tokenPayload!.id,
          action: "CREATE",
          entity: "ActivityCategory",
          entityId: activityCategory.id,
          newData: { name: activityCategory.name, sortOrder: activityCategory.sortOrder },
        },
      });

      return res.status(201).json({ status: "success", data: activityCategory });
    });

    return result;
  } catch (error: any) {
    console.error("Create activity category error:", error);
    return res.status(500).json({
      status: "error",
      message: error.message || "Failed to create activity category",
    });
  }
};
export const getActivityCategoriesController = async (req: Request, res: Response) => {
  try {
    const userId = req.tokenPayload!.id;

    const { isActive, search } = req.query as {
      isActive?: string;
      search?: string;
    };

    const where: any = { userId };

    // Filter by isActive
    if (isActive !== undefined) {
      where.isActive = isActive === "true";
    }

    // Search by name
    if (search) {
      where.name = {
        contains: search,
        mode: "insensitive" as const,
      };
    }

    const activityCategories = await prisma.activityCategory.findMany({
      where,
      orderBy: { sortOrder: "asc" },
      include: {
        activities: {
          select: {
            id: true,
            title: true,
            isCompleted: true,
          },
        },
      },
    });

    return res.status(200).json({ status: "success", data: activityCategories });
  } catch (error: any) {
    console.error("Get activity categories error:", error);
    return res.status(500).json({
      status: "error",
      message: error.message || "Failed to fetch activity categories",
    });
  }
};
export const getActivityCategoryByIdController = async (req: Request, res: Response) => {
  try {
    const userId = req.tokenPayload!.id;
    const { id } = req.params;

    const activityCategory = await prisma.activityCategory.findFirst({
      where: {
        id: Number(id),
        userId: userId,
      },
      include: {
        activities: {
          select: {
            id: true,
            title: true,
            startAt: true,
            isCompleted: true,
          },
        },
      },
    });

    if (!activityCategory) {
      return res.status(404).json({
        status: "error",
        message: "Activity category not found",
      });
    }

    return res.status(200).json({ status: "success", data: activityCategory });
  } catch (error: any) {
    console.error("Get activity category by id error:", error);
    return res.status(500).json({
      status: "error",
      message: error.message || "Failed to fetch activity category",
    });
  }
};
export const updateActivityCategoryController = async (req: Request, res: Response) => {
  try {
    const errors = await runValidations(req, activityCategorySchemaUpdate);
    if (!errors.isEmpty()) {
      return res.status(400).json({
        status: "error",
        messages: errors.array().map((e: any) => e.msg),
      });
    }

    const { id } = req.params;
    const { name, icon, color, sortOrder, isActive } = req.body;

    // Verify category belongs to current user
    const category = await prisma.activityCategory.findFirst({
      where: {
        id: Number(id),
        userId: req.tokenPayload!.id,
      },
    });

    if (!category) {
      return res.status(404).json({
        status: "error",
        message: "Activity category not found or does not belong to user",
      });
    }

    const result = await prisma.$transaction(async (tx) => {
      const updatedCategory = await tx.activityCategory.update({
        where: {
          id: Number(id),
        },
        data: {
          name: name || category.name,
          icon: icon !== undefined ? icon : category.icon,
          color: color !== undefined ? color : category.color,
          sortOrder: sortOrder !== undefined ? sortOrder : category.sortOrder,
          isActive: isActive !== undefined ? isActive : category.isActive,
        },
      });

      // Audit log
      await tx.auditLog.create({
        data: {
          userId: req.tokenPayload!.id,
          action: "UPDATE",
          entity: "ActivityCategory",
          entityId: updatedCategory.id,
          newData: {
            name: updatedCategory.name,
            sortOrder: updatedCategory.sortOrder,
          },
        },
      });

      return res.status(200).json({ status: "success", data: updatedCategory });
    });

    return result;
  } catch (error: any) {
    console.error("Update activity category error:", error);
    return res.status(500).json({
      status: "error",
      message: error.message || "Failed to update activity category",
    });
  }
};
export const deleteActivityCategoryController = async (req: Request, res: Response) => {
  try {
    const { id } = req.params;

    // Verify category belongs to current user
    const category = await prisma.activityCategory.findFirst({
      where: {
        id: Number(id),
        userId: req.tokenPayload!.id,
      },
    });

    if (!category) {
      return res.status(404).json({
        status: "error",
        message: "Activity category not found or does not belong to user",
      });
    }

    // Check if category has activities
    const activitiesCount = await prisma.activity.count({
      where: {
        categoryId: Number(id),
      },
    });

    if (activitiesCount > 0) {
      return res.status(400).json({
        status: "error",
        message: `Cannot delete activity category because it has ${activitiesCount} activity/activities. Please reassign or delete the activities first.`,
      });
    }

    const result = await prisma.$transaction(async (tx) => {
      // Audit log
      await tx.auditLog.create({
        data: {
          userId: req.tokenPayload!.id,
          action: "DELETE",
          entity: "ActivityCategory",
          entityId: Number(id),
          oldData: {
            name: category.name,
            sortOrder: category.sortOrder,
          },
        },
      });

      await tx.activityCategory.delete({
        where: {
          id: Number(id),
        },
      });

      return res.status(200).json({ status: "success", data: {} });
    });

    return result;
  } catch (error: any) {
    console.error("Delete activity category error:", error);
    return res.status(500).json({
      status: "error",
      message: error.message || "Failed to delete activity category",
    });
  }
};

export const toggleActivityCategoryActiveController = async (req: Request, res: Response) => {
  try {
    const { id } = req.params;

    // Verify category belongs to current user
    const category = await prisma.activityCategory.findFirst({
      where: {
        id: Number(id),
        userId: req.tokenPayload!.id,
      },
    });

    if (!category) {
      return res.status(404).json({
        status: "error",
        message: "Activity category not found or does not belong to user",
      });
    }

    const result = await prisma.$transaction(async (tx) => {
      const updatedCategory = await tx.activityCategory.update({
        where: {
          id: Number(id),
        },
        data: {
          isActive: !category.isActive,
        },
      });

      // Audit log
      await tx.auditLog.create({
        data: {
          userId: req.tokenPayload!.id,
          action: AuditAction.CREATE,
          entity: "ActivityCategory",
          entityId: updatedCategory.id,
          newData: { isActive: updatedCategory.isActive },
        },
      });

      return res.status(200).json({ status: "success", data: updatedCategory });
    });

    return result;
  } catch (error: any) {
    console.error("Toggle activity category active error:", error);
    return res.status(500).json({
      status: "error",
      message: error.message || "Failed to toggle activity category status",
    });
  }
};

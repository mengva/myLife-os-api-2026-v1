import { AuditAction, Prisma } from "@prisma/client";
import { Request } from "express";
import { StatusCodes } from "http-status-codes";
import { prisma } from "../../prisma";

const MAX_PAGE_SIZE = 100;

export const createAuditLog = async ({
  tx,
  actorId,
  action,
  entity,
  entityId,
  oldData,
  newData,
  description,
}: {
  tx: Prisma.TransactionClient;
  actorId?: number;
  action: AuditAction;
  entity: string;
  entityId: string | number;
  oldData?: Prisma.InputJsonValue | null;
  newData?: Prisma.InputJsonValue | null;
  description?: string;
}) => tx.auditLog.create({
  data: {
    userId: actorId,
    action,
    entity,
    entityId: String(entityId),
    oldData: oldData ?? undefined,
    newData: newData ?? undefined,
    description,
  },
});

export const getAuditLogs = async (req: Request) => {
  const actorId = Number(req.tokenPayload?.id);
  if (!Number.isSafeInteger(actorId) || actorId <= 0) {
    const error = new Error("Invalid authenticated user");
    Object.assign(error, { status: StatusCodes.UNAUTHORIZED });
    throw error;
  }

  const page = Number(req.query.page ?? 1);
  const limit = Number(req.query.limit ?? 20);
  if (!Number.isInteger(page) || page < 1 || !Number.isInteger(limit) || limit < 1 || limit > MAX_PAGE_SIZE) {
    const error = new Error(`page must be positive and limit must be between 1 and ${MAX_PAGE_SIZE}`);
    Object.assign(error, { status: StatusCodes.BAD_REQUEST });
    throw error;
  }

  const where: Prisma.AuditLogWhereInput = { userId: actorId };

  const action = req.query.action;
  if (action && !Object.values(AuditAction).includes(String(action) as AuditAction)) {
    const error = new Error("Invalid action filter");
    Object.assign(error, { status: StatusCodes.BAD_REQUEST });
    throw error;
  }
  if (action) where.action = String(action) as AuditAction;
  if (typeof req.query.entity === "string" && req.query.entity) {
    where.entity = { contains: req.query.entity, mode: "insensitive" };
  }
  const from = typeof req.query.from === "string" ? new Date(req.query.from) : undefined;
  const to = typeof req.query.to === "string" ? new Date(req.query.to) : undefined;
  if ((from && Number.isNaN(from.getTime())) || (to && Number.isNaN(to.getTime()))) {
    const error = new Error("Invalid date range");
    Object.assign(error, { status: StatusCodes.BAD_REQUEST });
    throw error;
  }
  if (from || to) where.createdAt = { gte: from, lte: to };
  if (typeof req.query.search === "string" && req.query.search.trim()) {
    const search = req.query.search.trim();
    where.OR = [
      { entity: { contains: search, mode: "insensitive" } },
      { entityId: { contains: search, mode: "insensitive" } },
      { description: { contains: search, mode: "insensitive" } },
    ];
  }

  const [result, totalCount] = await Promise.all([
    prisma.auditLog.findMany({ where, skip: (page - 1) * limit, take: limit, orderBy: { createdAt: "desc" } }),
    prisma.auditLog.count({ where }),
  ]);
  const pageCount = Math.ceil(totalCount / limit);
  return {
    meta: {
      currentPage: page,
      pageCount,
      totalCount,
      isFirstPage: page === 1,
      isLastPage: page >= pageCount,
      previousPage: page > 1 ? page - 1 : null,
      nextPage: page < pageCount ? page + 1 : null,
    },
    result,
  };
};

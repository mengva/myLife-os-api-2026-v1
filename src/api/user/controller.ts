/* eslint-disable no-magic-numbers */
import { Request, Response } from "express";
import { StatusCodes } from "http-status-codes";

import logger from "../../middleware/logger/config";
import {
  buildNewUser,
  buildUserRecord,
  hashPassword,
  isPhoneNumberTaken,
} from "./lib";

import { AuditAction } from "@prisma/client";
import { sendErrorResponse, sendSuccessResponse } from "../../api/lib";
import { prisma } from "../../prisma";
import { createAuditLog } from "../audit-log/service";
import { dataTokenPayload } from "../../utils/lib";
import {
  createUserervice,
  findUserervice,
  getAggregationUserListServices,
  getAllUserService,
  getOneuserervices,
  getUserLogService,
  updateUserAccountService,
} from "./service";
import { BuildNewUser } from "./types";

export const getManyUserController = async (req: Request, res: Response) => {
  try {
    const result = await getAllUserService(req);
    res.json({
      status: "ok",
      message: "success",
      ...result,
    });
  } catch (error) {
    logger.error(error);
    res.status(StatusCodes.INTERNAL_SERVER_ERROR).json({
      status: "error",
      message: "Failed to fetch folder",
    });
  }
};

export const getUserLogController = async (req: Request, res: Response) => {
  try {
    const result = await getUserLogService(req);
    res.json({
      status: "ok",
      message: "success",
      ...result,
    });
  } catch (error) {
    logger.error(error);
    res.status(StatusCodes.INTERNAL_SERVER_ERROR).json({
      status: "error",
      message: "Failed to fetch office logs",
    });
  }
};

export const getOneUserController = async (req: Request, res: Response) => {
  try {
    const id = Number(req.params.id);
    if (isNaN(id) || id <= 0) {
      res.status(400).json({ status: "error", message: "Invalid user ID" });
      return;
    }
    const user = await getOneuserervices({ id });
    if (!user) {
      res.status(404).json({ status: "error", message: "User not found" });
      return;
    }
    res.json({ status: "ok", message: "User retrieved successfully", ...user });
    return;
  } catch (error) {
    res.status(500).json({
      status: "error",
      message: "An unexpected error occurred",
      error: (error as Error).message,
    });
    return;
  }
};

export const createUserController = async (req: Request, res: Response) => {
  try {
    const changedById = dataTokenPayload(req, res)?.id;
    const body = req.body as BuildNewUser;
    const isPhoneExists = await isPhoneNumberTaken(body.phone);
    const hashedPassword = hashPassword(body.password);
    if (isPhoneExists) {
      return sendErrorResponse(
        res,
        StatusCodes.BAD_REQUEST,
        "ໝາຍເລກໂທລະສັບນີ້ ມີໃນລະບົບແລ້ວ",
      );
    }
    const transactionResult = await prisma.$transaction(async (tx) => {
      const newUser = buildNewUser({ ...body, password: hashedPassword }) as BuildNewUser;
      const user = await createUserervice(newUser, tx);
      await createAuditLog({
        tx,
        actorId: Number(changedById),
        action: AuditAction.CREATE,
        entity: "user",
        entityId: user.id,
        newData: safeUserAuditData(user),
        description: "User account created",
      });
      return user;
    });
    return sendSuccessResponse(res, StatusCodes.CREATED, "ສ້າງບັນຊີສໍາເລັດ", { transactionResult });
  } catch (error) {
    logger.error(error);
    return sendErrorResponse(res, StatusCodes.INTERNAL_SERVER_ERROR, "ສ້າງບັນຊີບໍ່ສໍາເລັດ");
  } finally {
    await prisma.$disconnect();
  }
};

export const updateUserEditAccountController = async (
  req: Request,
  res: Response,
) => {
  const id = Number(req.params.id);
  try {
    const changedBy = dataTokenPayload(req, res)?.id;
    const transactionResult = await prisma.$transaction(async (tx) => {
      const data = await buildUserRecord(req.body);
      const existingCompany = await tx.user.findUnique({ where: { id } });
      const checkPhone = await findUserervice(data.phone, tx);
      if (checkPhone && checkPhone.id !== id) {
        res.status(StatusCodes.INTERNAL_SERVER_ERROR).json({
          status: "error",
          message: "ເບີໂທນີ້ ຖືກໃຊ້ງານແລ້ວ",
        });
        return;
      }
      const result = await updateUserAccountService({ data, id, tx });
      if (!existingCompany || !result) {
        throw new Error("User not found or update failed");
      }
      await createAuditLog({
        tx,
        actorId: Number(changedBy),
        action: AuditAction.UPDATE,
        entity: "user",
        entityId: id,
        oldData: safeUserAuditData(existingCompany),
        newData: safeUserAuditData(result),
        description: "User account updated",
      });
      return result;
    });
    res.json({
      status: "success",
      message: "edit success",
      data: transactionResult,
    });
    return;
  } catch (e) {
    logger.error(e);
    res.status(StatusCodes.INTERNAL_SERVER_ERROR).json({
      status: "error",
      message: "An unexpected error occurred",
    });
    return;
  } finally {
    await prisma.$disconnect();
  }
};

export const deleteUserController = async (req: Request, res: Response) => {
  const id = Number(req.params.id);
  if (!Number.isSafeInteger(id) || id <= 0) {
    res.status(StatusCodes.BAD_REQUEST).json({ status: "error", message: "Invalid user ID" });
    return;
  }
  try {
    const actorId = Number(dataTokenPayload(req, res)?.id);
    await prisma.$transaction(async (tx) => {
      const existingUser = await tx.user.findUnique({ where: { id } });
      if (!existingUser) {
        const error = new Error("User not found");
        Object.assign(error, { status: StatusCodes.NOT_FOUND });
        throw error;
      }
      await tx.user.update({ where: { id }, data: { isActive: false, deletedAt: new Date() } });
      await createAuditLog({
        tx,
        actorId,
        action: AuditAction.DELETE,
        entity: "user",
        entityId: id,
        oldData: safeUserAuditData(existingUser),
        description: "User account deleted",
      });
    });
    res.json({ status: "success", message: "User deleted successfully" });
  } catch (error) {
    const status = typeof error === "object" && error !== null && "status" in error
      ? Number(error.status)
      : StatusCodes.INTERNAL_SERVER_ERROR;
    if (status >= StatusCodes.INTERNAL_SERVER_ERROR) { logger.error(error); }
    res.status(status).json({ status: "error", message: error instanceof Error ? error.message : "Failed to delete user" });
  } finally {
    await prisma.$disconnect();
  }
};

const safeUserAuditData = (record: {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  username: string;
  role: string;
  isActive: boolean;
}) => ({
  id: record.id,
  firstName: record.firstName,
  lastName: record.lastName,
  email: record.email,
  phone: record.phone,
  username: record.username,
  role: record.role,
  isActive: record.isActive,
});

export const getAggregationUserController = async (
  req: Request,
  res: Response,
) => {
  try {
    const user = await getAggregationUserListServices();
    res.json({
      status: "ok",
      message: "success",
      ...user,
    });
    return;
  } catch (error) {
    res.status(500).json({
      status: "error",
      message: "An error occurred while fetching user aggregation.",
      error: error instanceof Error ? error.message : "Unknown error",
    });
  }
};

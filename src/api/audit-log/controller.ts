import { Request, Response } from "express";
import { StatusCodes } from "http-status-codes";
import logger from "../../middleware/logger/config";
import { getAuditLogs } from "./service";

export const getAuditLogsController = async (req: Request, res: Response) => {
  try {
    const result = await getAuditLogs(req);
    res.json({ status: "ok", message: "success", ...result });
  } catch (error) {
    const status = typeof error === "object" && error !== null && "status" in error
      ? Number(error.status)
      : StatusCodes.INTERNAL_SERVER_ERROR;
    if (status >= StatusCodes.INTERNAL_SERVER_ERROR) { logger.error(error); }
    res.status(status).json({
      status: "error",
      message: error instanceof Error ? error.message : "Failed to fetch activity history",
    });
  }
};

import { Router } from "express";
import { authenticate } from "../../utils/jwt";
import { getAuditLogsController } from "./controller";

const router = Router();

router.get("/audit-logs", authenticate, getAuditLogsController);

export default router;

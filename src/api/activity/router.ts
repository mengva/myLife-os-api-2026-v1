import { Router } from "express";
import {
  createActivityController,
  getActivitiesController,
} from "./controller";
import { valResult } from "src/utils/validateResult";
import { authenticate } from "src/utils/jwt";

const router = Router();

router.post("/", authenticate, valResult, createActivityController);
router.get("/", authenticate, getActivitiesController);
// router.get("/:id", authenticate, getActivityByIdController);
// router.put("/:id", authenticate, valResult, updateActivityController);
// router.delete("/:id", authenticate, deleteActivityController);
// router.patch("/:id/toggle", authenticate, toggleCompletionController);
// router.get("/categories", authenticate, getCategoriesController);

export default router;
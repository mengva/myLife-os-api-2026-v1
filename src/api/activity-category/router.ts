import { Router } from "express";
import {
  createActivityCategoryController,
  getActivityCategoriesController,
  getActivityCategoryByIdController,
  updateActivityCategoryController,
  deleteActivityCategoryController,
  toggleActivityCategoryActiveController,
} from "./controller";
import { valResult } from "src/utils/validateResult";
import { authenticate } from "src/utils/jwt";

const router = Router();

// ActivityCategory routes
router.post(
  "/",
  authenticate,
  valResult,
  createActivityCategoryController,
);
router.get(
  "/",
  authenticate,
  valResult,
  getActivityCategoriesController,
);
router.get(
  "/:id",
  authenticate,
  getActivityCategoryByIdController,
);
router.put(
  "/:id",
  authenticate,
  valResult,
  updateActivityCategoryController,
);
router.delete(
  "/:id",
  authenticate,
  deleteActivityCategoryController,
);
router.patch(
  "/:id/toggle-active",
  authenticate,
  valResult,
  toggleActivityCategoryActiveController,
);

export default router;
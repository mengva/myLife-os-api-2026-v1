import { body, query } from "express-validator";

export const activityCategorySchemaCreate = [
  body("name")
    .notEmpty()
    .withMessage("ກະລຸນາປ້ອນ name")
    .isString()
    .withMessage("name ຕ້ອງເປັນຂໍ້ຄວາມ"),
  body("icon")
    .optional()
    .isString()
    .withMessage("icon ຕ້ອງເປັນຂໍ້ຄວາມ"),
  body("color")
    .optional()
    .isString()
    .withMessage("color ຕ້ອງເປັນຂໍ້ຄວາມ"),
  body("sortOrder")
    .optional()
    .isInt({ min: 0 })
    .withMessage("sortOrder ຕ້ອງເປັນเลขจำนวนเต็ม 0 ขึ้นไป"),
  body("isActive")
    .optional()
    .isBoolean()
    .withMessage("isActive ຕ້ອງເປັນ true/false"),
];

export const activityCategorySchemaUpdate = [
  body("name")
    .optional()
    .notEmpty()
    .withMessage("name ຕ້ອງເປັນຂໍ້ຄວາມ")
    .isString()
    .withMessage("name ຕ້ອງເປັນຂໍ້ຄວາມ"),
  body("icon")
    .optional()
    .isString()
    .withMessage("icon ຕ້ອງເປັນຂໍ້ຄວາມ"),
  body("color")
    .optional()
    .isString()
    .withMessage("color ຕ້ອງເປັນຂໍ້ຄວາມ"),
  body("sortOrder")
    .optional()
    .isInt({ min: 0 })
    .withMessage("sortOrder ຕ້ອງເປັນเลขจำนวนเต็ม 0 ขึ้นไป"),
  body("isActive")
    .optional()
    .isBoolean()
    .withMessage("isActive ຕ້ອງເປັນ true/false"),
];

export const activityCategorySchemaSearch = [
  body("search")
    .optional()
    .isString()
    .withMessage("ຄຳຄົ້ນຫາ ຕ້ອງເປັນຂໍ້ຄວາມ"),
  body("isActive")
    .optional()
    .isIn(["true", "false"])
    .withMessage("isActive ຕ້ອງເປັປັດ true/false"),
];

export const activityCategorySchemaToggleActive = [
  body("isActive")
    .notEmpty()
    .withMessage("ກະລຸນາປ້ອນ ສະຖານະສຳເລັດ")
    .isBoolean()
    .withMessage("ກະລຸນາປ້ອນ ສະຖານະສຳເລັດ ໃຫ້ຖືກຕ້ອງ (true/false)")
    .toBoolean(),
];
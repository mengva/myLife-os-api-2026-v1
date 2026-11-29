import { body, query } from "express-validator";

export const activitySchemaCreate = [
  body("title")
    .notEmpty()
    .withMessage("ກະລຸນາປ້ອນ ຫົວຂໍ້")
    .isString()
    .withMessage("ຫົວຂໍ້ ຕ້ອງເປັນຂໍ້ຄວາມ"),
  body("description")
    .optional()
    .isString()
    .withMessage("ລາຍລະອຽດ ຕ້ອງເປັນຂໍ້ຄວາມ"),
  body("location")
    .optional()
    .isString()
    .withMessage("ສະຖານທີ່ ຕ້ອງເປັນຂໍ້ຄວາມ"),
  body("startAt")
    .optional()
    .isISO8601()
    .withMessage("ວັນທີເລີ່ມຕົ້ນ ຕ້ອງເປັນວັນທີທີ່ຖືກຕ້ອງ")
    .toDate(),
  body("endAt")
    .optional()
    .isISO8601()
    .withMessage("ວັນທີສິ້ນສຸດ ຕ້ອງເປັນວັນທີທີ່ຖືກຕ້ອງ")
    .toDate(),
  body("isAllDay")
    .optional()
    .isBoolean()
    .withMessage("ກະລຸນາປ້ອນ ສະຖານະໝົດມື້ ໃຫ້ຖືກຕ້ອງ (true/false)")
    .toBoolean(),
  body("categoryId")
    .optional()
    .isNumeric()
    .withMessage("ລະຫັດໝວດໝູ່ ຕ້ອງເປັນຕົວເລກ")
    .toInt(),
  body("color")
    .optional()
    .isString()
    .withMessage("ສີ ຕ້ອງເປັນຂໍ້ຄວາມ"),
];

export const activitySchemaUpdate = [
  body("title")
    .optional()
    .notEmpty()
    .withMessage("ກະລຸນາປ້ອນ ຫົວຂໍ້")
    .isString()
    .withMessage("ຫົວຂໍ້ ຕ້ອງເປັນຂໍ້ຄວາມ"),
  body("description")
    .optional()
    .isString()
    .withMessage("ລາຍລະອຽດ ຕ້ອງເປັນຂໍ້ຄວາມ"),
  body("location")
    .optional()
    .isString()
    .withMessage("ສະຖານທີ່ ຕ້ອງເປັນຂໍ້ຄວາມ"),
  body("startAt")
    .optional()
    .isISO8601()
    .withMessage("ວັນທີເລີ່ມຕົ້ນ ຕ້ອງເປັນວັນທີທີ່ຖືກຕ້ອງ")
    .toDate(),
  body("endAt")
    .optional()
    .isISO8601()
    .withMessage("ວັນທີສິ້ນສຸດ ຕ້ອງເປັນວັນທີທີ່ຖືກຕ້ອງ")
    .toDate(),
  body("isAllDay")
    .optional()
    .isBoolean()
    .withMessage("ກະລຸນາປ້ອນ ສະຖານະໝົດມື້ ໃຫ້ຖືກຕ້ອງ (true/false)")
    .toBoolean(),
  body("categoryId")
    .optional()
    .isNumeric()
    .withMessage("ລະຫັດໝວດໝູ່ ຕ້ອງເປັນຕົວເລກ")
    .toInt(),
  body("color")
    .optional()
    .isString()
    .withMessage("ສີ ຕ້ອງເປັນຂໍ້ຄວາມ"),
  body("isCompleted")
    .optional()
    .isBoolean()
    .withMessage("ກະລຸນາປ້ອນ ສະຖານະສຳເລັດ ໃຫ້ຖືກຕ້ອງ (true/false)")
    .toBoolean(),
];

export const activitySchemaToggleCompletion = [
  body("isCompleted")
    .notEmpty()
    .withMessage("ກະລຸນາປ້ອນ ສະຖານະສຳເລັດ")
    .isBoolean()
    .withMessage("ກະລຸນາປ້ອນ ສະຖານະສຳເລັດ ໃຫ້ຖືກຕ້ອງ (true/false)")
    .toBoolean(),
];

// ໃຊ້ `body` ຕາມທີ່ຂໍ; ປ່ຽນເປັນ `query(...)` ຖ້າຮັບຄ່າຜ່ານ `req.query`
export const activitySchemaSearch = [
  body("search")
    .optional()
    .isString()
    .withMessage("ຄຳຄົ້ນຫາ ຕ້ອງເປັນຂໍ້ຄວາມ"),
  body("status")
    .optional()
    .isIn(["all", "pending", "done"])
    .withMessage("ກະລຸນາປ້ອນ ສະຖານະ ທີ່ຖືກຕ້ອງ (all, pending, done)"),
  body("categoryId")
    .optional()
    .isString()
    .withMessage("ລະຫັດໝວດໝູ່ ຕ້ອງເປັນຂໍ້ຄວາມ"),
  body("startDate")
    .optional()
    .isISO8601()
    .withMessage("ວັນທີເລີ່ມຕົ້ນ ຕ້ອງເປັນວັນທີທີ່ຖືກຕ້ອງ")
    .toDate(),
  body("endDate")
    .optional()
    .isISO8601()
    .withMessage("ວັນທີສິ້ນສຸດ ຕ້ອງເປັນວັນທີທີ່ຖືກຕ້ອງ")
    .toDate(),
];
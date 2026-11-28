/*
  Warnings:

  - A unique constraint covering the columns `[id_card_number]` on the table `users` will be added. If there are existing duplicate values, this will fail.
  - A unique constraint covering the columns `[passport_number]` on the table `users` will be added. If there are existing duplicate values, this will fail.

*/
-- CreateEnum
CREATE TYPE "document_status" AS ENUM ('PENDING_ISSUANCE', 'ISSUED', 'EXPIRED');

-- AlterTable
ALTER TABLE "users" ADD COLUMN     "country_name" TEXT,
ADD COLUMN     "district_name" TEXT,
ADD COLUMN     "english_first_name" TEXT,
ADD COLUMN     "english_last_name" TEXT,
ADD COLUMN     "ethnicGroup" TEXT,
ADD COLUMN     "id_card_expiry_date" TIMESTAMP(3),
ADD COLUMN     "id_card_number" TEXT,
ADD COLUMN     "id_card_status" "document_status",
ADD COLUMN     "nationality" TEXT,
ADD COLUMN     "passport_expiry_date" TIMESTAMP(3),
ADD COLUMN     "passport_number" TEXT,
ADD COLUMN     "passport_status" "document_status",
ADD COLUMN     "province_name" TEXT,
ADD COLUMN     "religion" TEXT,
ADD COLUMN     "village_name" TEXT;

-- CreateIndex
CREATE UNIQUE INDEX "users_id_card_number_key" ON "users"("id_card_number");

-- CreateIndex
CREATE UNIQUE INDEX "users_passport_number_key" ON "users"("passport_number");

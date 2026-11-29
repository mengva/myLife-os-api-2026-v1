/*
  Warnings:

  - Changed the type of `entity_id` on the `audit_logs` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.

*/
-- AlterTable
ALTER TABLE "audit_logs" DROP COLUMN "entity_id",
ADD COLUMN     "entity_id" INTEGER NOT NULL;

-- CreateIndex
CREATE INDEX "audit_logs_entity_entity_id_idx" ON "audit_logs"("entity", "entity_id");

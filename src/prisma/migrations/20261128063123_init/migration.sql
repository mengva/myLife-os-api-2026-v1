/*
  Warnings:

  - The primary key for the `activities` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `activities` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `category_id` column on the `activities` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `activity_categories` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `activity_categories` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `auth_accounts` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `auth_accounts` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `category_budgets` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `category_budgets` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `daily_journals` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `daily_journals` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `daily_moods` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `daily_moods` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `debt_payments` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `debt_payments` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `debts` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `debts` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `finance_accounts` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `finance_accounts` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `finance_categories` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `finance_categories` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `goal_progress_logs` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `goal_progress_logs` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `goals` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `goals` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `habit_logs` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `habit_logs` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `habits` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `habits` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `learning_records` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `learning_records` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `monthly_budgets` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `monthly_budgets` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `recurring_expense_logs` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `recurring_expense_logs` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `transaction_id` column on the `recurring_expense_logs` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `recurring_expenses` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `recurring_expenses` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `category_id` column on the `recurring_expenses` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `account_id` column on the `recurring_expenses` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `savings_contributions` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `savings_contributions` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `savings_goals` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `savings_goals` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `transactions` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `transactions` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `category_id` column on the `transactions` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `transfers` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `transfers` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - Changed the type of `monthly_budget_id` on the `category_budgets` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `category_id` on the `category_budgets` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `debt_id` on the `debt_payments` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `account_id` on the `debt_payments` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `transaction_id` on the `debt_payments` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `goal_id` on the `goal_progress_logs` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `habit_id` on the `habit_logs` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `recurring_expense_id` on the `recurring_expense_logs` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `savings_goal_id` on the `savings_contributions` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `account_id` on the `transactions` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `from_account_id` on the `transfers` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `to_account_id` on the `transfers` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.

*/
-- DropForeignKey
ALTER TABLE "activities" DROP CONSTRAINT "activities_category_id_fkey";

-- DropForeignKey
ALTER TABLE "category_budgets" DROP CONSTRAINT "category_budgets_category_id_fkey";

-- DropForeignKey
ALTER TABLE "category_budgets" DROP CONSTRAINT "category_budgets_monthly_budget_id_fkey";

-- DropForeignKey
ALTER TABLE "debt_payments" DROP CONSTRAINT "debt_payments_account_id_fkey";

-- DropForeignKey
ALTER TABLE "debt_payments" DROP CONSTRAINT "debt_payments_debt_id_fkey";

-- DropForeignKey
ALTER TABLE "debt_payments" DROP CONSTRAINT "debt_payments_transaction_id_fkey";

-- DropForeignKey
ALTER TABLE "goal_progress_logs" DROP CONSTRAINT "goal_progress_logs_goal_id_fkey";

-- DropForeignKey
ALTER TABLE "habit_logs" DROP CONSTRAINT "habit_logs_habit_id_fkey";

-- DropForeignKey
ALTER TABLE "recurring_expense_logs" DROP CONSTRAINT "recurring_expense_logs_recurring_expense_id_fkey";

-- DropForeignKey
ALTER TABLE "recurring_expense_logs" DROP CONSTRAINT "recurring_expense_logs_transaction_id_fkey";

-- DropForeignKey
ALTER TABLE "recurring_expenses" DROP CONSTRAINT "recurring_expenses_account_id_fkey";

-- DropForeignKey
ALTER TABLE "recurring_expenses" DROP CONSTRAINT "recurring_expenses_category_id_fkey";

-- DropForeignKey
ALTER TABLE "savings_contributions" DROP CONSTRAINT "savings_contributions_savings_goal_id_fkey";

-- DropForeignKey
ALTER TABLE "transactions" DROP CONSTRAINT "transactions_account_id_fkey";

-- DropForeignKey
ALTER TABLE "transactions" DROP CONSTRAINT "transactions_category_id_fkey";

-- DropForeignKey
ALTER TABLE "transfers" DROP CONSTRAINT "transfers_from_account_id_fkey";

-- DropForeignKey
ALTER TABLE "transfers" DROP CONSTRAINT "transfers_to_account_id_fkey";

-- AlterTable
ALTER TABLE "activities" DROP CONSTRAINT "activities_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
DROP COLUMN "category_id",
ADD COLUMN     "category_id" INTEGER,
ADD CONSTRAINT "activities_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "activity_categories" DROP CONSTRAINT "activity_categories_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
ADD CONSTRAINT "activity_categories_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "auth_accounts" DROP CONSTRAINT "auth_accounts_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
ADD CONSTRAINT "auth_accounts_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "category_budgets" DROP CONSTRAINT "category_budgets_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
DROP COLUMN "monthly_budget_id",
ADD COLUMN     "monthly_budget_id" INTEGER NOT NULL,
DROP COLUMN "category_id",
ADD COLUMN     "category_id" INTEGER NOT NULL,
ADD CONSTRAINT "category_budgets_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "daily_journals" DROP CONSTRAINT "daily_journals_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
ADD CONSTRAINT "daily_journals_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "daily_moods" DROP CONSTRAINT "daily_moods_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
ADD CONSTRAINT "daily_moods_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "debt_payments" DROP CONSTRAINT "debt_payments_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
DROP COLUMN "debt_id",
ADD COLUMN     "debt_id" INTEGER NOT NULL,
DROP COLUMN "account_id",
ADD COLUMN     "account_id" INTEGER NOT NULL,
DROP COLUMN "transaction_id",
ADD COLUMN     "transaction_id" INTEGER NOT NULL,
ADD CONSTRAINT "debt_payments_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "debts" DROP CONSTRAINT "debts_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
ADD CONSTRAINT "debts_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "finance_accounts" DROP CONSTRAINT "finance_accounts_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
ADD CONSTRAINT "finance_accounts_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "finance_categories" DROP CONSTRAINT "finance_categories_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
ADD CONSTRAINT "finance_categories_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "goal_progress_logs" DROP CONSTRAINT "goal_progress_logs_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
DROP COLUMN "goal_id",
ADD COLUMN     "goal_id" INTEGER NOT NULL,
ADD CONSTRAINT "goal_progress_logs_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "goals" DROP CONSTRAINT "goals_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
ADD CONSTRAINT "goals_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "habit_logs" DROP CONSTRAINT "habit_logs_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
DROP COLUMN "habit_id",
ADD COLUMN     "habit_id" INTEGER NOT NULL,
ADD CONSTRAINT "habit_logs_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "habits" DROP CONSTRAINT "habits_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
ADD CONSTRAINT "habits_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "learning_records" DROP CONSTRAINT "learning_records_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
ADD CONSTRAINT "learning_records_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "monthly_budgets" DROP CONSTRAINT "monthly_budgets_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
ADD CONSTRAINT "monthly_budgets_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "recurring_expense_logs" DROP CONSTRAINT "recurring_expense_logs_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
DROP COLUMN "recurring_expense_id",
ADD COLUMN     "recurring_expense_id" INTEGER NOT NULL,
DROP COLUMN "transaction_id",
ADD COLUMN     "transaction_id" INTEGER,
ADD CONSTRAINT "recurring_expense_logs_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "recurring_expenses" DROP CONSTRAINT "recurring_expenses_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
DROP COLUMN "category_id",
ADD COLUMN     "category_id" INTEGER,
DROP COLUMN "account_id",
ADD COLUMN     "account_id" INTEGER,
ADD CONSTRAINT "recurring_expenses_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "savings_contributions" DROP CONSTRAINT "savings_contributions_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
DROP COLUMN "savings_goal_id",
ADD COLUMN     "savings_goal_id" INTEGER NOT NULL,
ADD CONSTRAINT "savings_contributions_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "savings_goals" DROP CONSTRAINT "savings_goals_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
ADD CONSTRAINT "savings_goals_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "transactions" DROP CONSTRAINT "transactions_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
DROP COLUMN "account_id",
ADD COLUMN     "account_id" INTEGER NOT NULL,
DROP COLUMN "category_id",
ADD COLUMN     "category_id" INTEGER,
ADD CONSTRAINT "transactions_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "transfers" DROP CONSTRAINT "transfers_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
DROP COLUMN "from_account_id",
ADD COLUMN     "from_account_id" INTEGER NOT NULL,
DROP COLUMN "to_account_id",
ADD COLUMN     "to_account_id" INTEGER NOT NULL,
ADD CONSTRAINT "transfers_pkey" PRIMARY KEY ("id");

-- CreateIndex
CREATE INDEX "activities_category_id_idx" ON "activities"("category_id");

-- CreateIndex
CREATE UNIQUE INDEX "category_budgets_monthly_budget_id_category_id_key" ON "category_budgets"("monthly_budget_id", "category_id");

-- CreateIndex
CREATE UNIQUE INDEX "debt_payments_transaction_id_key" ON "debt_payments"("transaction_id");

-- CreateIndex
CREATE INDEX "debt_payments_debt_id_paid_at_idx" ON "debt_payments"("debt_id", "paid_at");

-- CreateIndex
CREATE INDEX "goal_progress_logs_goal_id_created_at_idx" ON "goal_progress_logs"("goal_id", "created_at");

-- CreateIndex
CREATE UNIQUE INDEX "habit_logs_habit_id_date_key" ON "habit_logs"("habit_id", "date");

-- CreateIndex
CREATE UNIQUE INDEX "recurring_expense_logs_transaction_id_key" ON "recurring_expense_logs"("transaction_id");

-- CreateIndex
CREATE UNIQUE INDEX "recurring_expense_logs_recurring_expense_id_due_at_key" ON "recurring_expense_logs"("recurring_expense_id", "due_at");

-- CreateIndex
CREATE INDEX "savings_contributions_savings_goal_id_contributed_at_idx" ON "savings_contributions"("savings_goal_id", "contributed_at");

-- CreateIndex
CREATE INDEX "transactions_account_id_transaction_at_idx" ON "transactions"("account_id", "transaction_at");

-- CreateIndex
CREATE INDEX "transactions_category_id_idx" ON "transactions"("category_id");

-- CreateIndex
CREATE INDEX "transfers_from_account_id_idx" ON "transfers"("from_account_id");

-- CreateIndex
CREATE INDEX "transfers_to_account_id_idx" ON "transfers"("to_account_id");

-- AddForeignKey
ALTER TABLE "activities" ADD CONSTRAINT "activities_category_id_fkey" FOREIGN KEY ("category_id") REFERENCES "activity_categories"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "goal_progress_logs" ADD CONSTRAINT "goal_progress_logs_goal_id_fkey" FOREIGN KEY ("goal_id") REFERENCES "goals"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "habit_logs" ADD CONSTRAINT "habit_logs_habit_id_fkey" FOREIGN KEY ("habit_id") REFERENCES "habits"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_budgets" ADD CONSTRAINT "category_budgets_monthly_budget_id_fkey" FOREIGN KEY ("monthly_budget_id") REFERENCES "monthly_budgets"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_budgets" ADD CONSTRAINT "category_budgets_category_id_fkey" FOREIGN KEY ("category_id") REFERENCES "finance_categories"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "transactions" ADD CONSTRAINT "transactions_account_id_fkey" FOREIGN KEY ("account_id") REFERENCES "finance_accounts"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "transactions" ADD CONSTRAINT "transactions_category_id_fkey" FOREIGN KEY ("category_id") REFERENCES "finance_categories"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "transfers" ADD CONSTRAINT "transfers_from_account_id_fkey" FOREIGN KEY ("from_account_id") REFERENCES "finance_accounts"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "transfers" ADD CONSTRAINT "transfers_to_account_id_fkey" FOREIGN KEY ("to_account_id") REFERENCES "finance_accounts"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "recurring_expenses" ADD CONSTRAINT "recurring_expenses_category_id_fkey" FOREIGN KEY ("category_id") REFERENCES "finance_categories"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "recurring_expenses" ADD CONSTRAINT "recurring_expenses_account_id_fkey" FOREIGN KEY ("account_id") REFERENCES "finance_accounts"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "recurring_expense_logs" ADD CONSTRAINT "recurring_expense_logs_recurring_expense_id_fkey" FOREIGN KEY ("recurring_expense_id") REFERENCES "recurring_expenses"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "recurring_expense_logs" ADD CONSTRAINT "recurring_expense_logs_transaction_id_fkey" FOREIGN KEY ("transaction_id") REFERENCES "transactions"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "savings_contributions" ADD CONSTRAINT "savings_contributions_savings_goal_id_fkey" FOREIGN KEY ("savings_goal_id") REFERENCES "savings_goals"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "debt_payments" ADD CONSTRAINT "debt_payments_debt_id_fkey" FOREIGN KEY ("debt_id") REFERENCES "debts"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "debt_payments" ADD CONSTRAINT "debt_payments_account_id_fkey" FOREIGN KEY ("account_id") REFERENCES "finance_accounts"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "debt_payments" ADD CONSTRAINT "debt_payments_transaction_id_fkey" FOREIGN KEY ("transaction_id") REFERENCES "transactions"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

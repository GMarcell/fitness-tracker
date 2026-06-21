-- CreateEnum
CREATE TYPE "GoalPriority" AS ENUM ('PRIMARY', 'SECONDARY');

-- AlterTable
ALTER TABLE "Goal" ADD COLUMN     "priority" "GoalPriority" NOT NULL DEFAULT 'SECONDARY';

-- CreateTable
CREATE TABLE "FitnessStandard" (
    "id" TEXT NOT NULL,
    "metric" TEXT NOT NULL,
    "unit" "MetricUnit" NOT NULL,
    "ageMin" INTEGER,
    "ageMax" INTEGER,
    "gender" TEXT,
    "level" TEXT NOT NULL,
    "value" DOUBLE PRECISION NOT NULL,

    CONSTRAINT "FitnessStandard_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "FitnessStandard_metric_level_idx" ON "FitnessStandard"("metric", "level");

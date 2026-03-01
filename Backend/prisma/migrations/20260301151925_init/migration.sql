-- CreateEnum
CREATE TYPE "GameStatus" AS ENUM ('ACTIVE', 'WON', 'BANKRUPT');

-- CreateTable
CREATE TABLE "User" (
    "id" SERIAL NOT NULL,
    "name" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "password" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "User_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Game" (
    "id" SERIAL NOT NULL,
    "userId" INTEGER NOT NULL,
    "status" "GameStatus" NOT NULL DEFAULT 'ACTIVE',
    "currentYear" INTEGER NOT NULL DEFAULT 1,
    "currentQuarter" INTEGER NOT NULL DEFAULT 1,
    "cashCents" BIGINT NOT NULL DEFAULT 1000000,
    "engineers" INTEGER NOT NULL DEFAULT 4,
    "sales" INTEGER NOT NULL DEFAULT 2,
    "productQuality" INTEGER NOT NULL DEFAULT 50,
    "cumulativeProfitCents" BIGINT NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Game_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Turn" (
    "id" SERIAL NOT NULL,
    "gameId" INTEGER NOT NULL,
    "year" INTEGER NOT NULL,
    "quarter" INTEGER NOT NULL,
    "priceCents" INTEGER NOT NULL,
    "hireEngineers" INTEGER NOT NULL DEFAULT 0,
    "hireSalesStaff" INTEGER NOT NULL DEFAULT 0,
    "salaryPct" INTEGER NOT NULL DEFAULT 100,
    "demand" DOUBLE PRECISION NOT NULL,
    "unitSold" INTEGER NOT NULL,
    "revenueCents" BIGINT NOT NULL,
    "payrollCents" BIGINT NOT NULL,
    "netIncomeCents" BIGINT NOT NULL,
    "hireCostCents" BIGINT NOT NULL,
    "cashEndCents" BIGINT NOT NULL,
    "qualityEnd" INTEGER NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Turn_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "User_email_key" ON "User"("email");

-- CreateIndex
CREATE INDEX "Game_userId_idx" ON "Game"("userId");

-- CreateIndex
CREATE INDEX "Game_status_idx" ON "Game"("status");

-- CreateIndex
CREATE INDEX "Turn_gameId_createdAt_idx" ON "Turn"("gameId", "createdAt");

-- CreateIndex
CREATE INDEX "Turn_gameId_year_quarter_idx" ON "Turn"("gameId", "year", "quarter");

-- CreateIndex
CREATE UNIQUE INDEX "Turn_gameId_year_quarter_key" ON "Turn"("gameId", "year", "quarter");

-- AddForeignKey
ALTER TABLE "Game" ADD CONSTRAINT "Game_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Turn" ADD CONSTRAINT "Turn_gameId_fkey" FOREIGN KEY ("gameId") REFERENCES "Game"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

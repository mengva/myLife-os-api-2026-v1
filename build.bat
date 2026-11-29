@echo off
cd /d "C:\Users\lmcom\Desktop\mvLifeOS_2026\v1\myLife-os-api-2026-v1"
echo Building backend API...
npx tsc
npm run copy-swagger
echo Build complete.
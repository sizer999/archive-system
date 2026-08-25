@echo off
chcp 65001 >nul
title تشغيل النظام أونلاين - نظام أرشفة معاملات المراجعين
cd /d "%~dp0"

echo تثبيت المتطلبات (أول مرة فقط قد يستغرق وقتاً)...
python -m pip install -r requirements.txt --quiet

echo.
echo تشغيل النظام كخادم أونلاين على المنفذ 8080...
echo لا تغلق هذه النافذة طالما تريد للنظام أن يبقى متاحاً.
echo.
python run_server.py

pause

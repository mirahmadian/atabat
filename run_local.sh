#!/bin/bash

# اسکریپت راه‌اندازی محلی پروژه atabat

echo "🚀 در حال راه‌اندازی پروژه atabat..."
echo ""

# بررسی وجود فایل .env
if [ ! -f .env ]; then
    echo "⚠️  فایل .env یافت نشد!"
    echo "📝 در حال ایجاد از .env.example..."
    
    if [ -f .env.example ]; then
        cp .env.example .env
        echo "✅ فایل .env ایجاد شد"
        echo ""
        echo "⚠️  لطفاً فایل .env را ویرایش کنید و مقادیر صحیح را وارد کنید:"
        echo "   - DATABASE_URL: آدرس اتصال به PostgreSQL"
        echo "   - BOT_API_TOKEN: توکن ربات بله"
        echo ""
        echo "سپس دوباره این اسکریپت را اجرا کنید."
        exit 1
    else
        echo "❌ فایل .env.example نیز یافت نشد!"
        exit 1
    fi
fi

# خواندن متغیرهای محیطی از .env
echo "📖 در حال خواندن متغیرهای محیطی از .env..."
export $(cat .env | grep -v '^#' | xargs)

# بررسی متغیرهای ضروری
if [ -z "$DATABASE_URL" ]; then
    echo "❌ خطا: DATABASE_URL در فایل .env تنظیم نشده است!"
    exit 1
fi

if [ -z "$BOT_API_TOKEN" ]; then
    echo "⚠️  هشدار: BOT_API_TOKEN در فایل .env تنظیم نشده است!"
    echo "   ربات بله کار نخواهد کرد، اما پنل ادمین قابل استفاده است."
fi

# بررسی نصب وابستگی‌ها
echo "🔍 بررسی وابستگی‌ها..."
if ! python3 -c "import flask" 2>/dev/null; then
    echo "📦 در حال نصب وابستگی‌ها..."
    pip install -r requirements.txt
fi

# بررسی وجود جدول در دیتابیس
echo "🗄️  بررسی دیتابیس..."
if python3 -c "
import psycopg2
import os
try:
    conn = psycopg2.connect(os.environ['DATABASE_URL'])
    cursor = conn.cursor()
    cursor.execute(\"SELECT to_regclass('public.rahnama')\")
    result = cursor.fetchone()[0]
    conn.close()
    exit(0 if result else 1)
except:
    exit(1)
" 2>/dev/null; then
    echo "✅ جدول rahnama موجود است"
else
    echo "⚠️  جدول rahnama وجود ندارد"
    echo "📝 در حال ایجاد جدول..."
    python3 init_db.py
    if [ $? -eq 0 ]; then
        echo "✅ جدول با موفقیت ایجاد شد"
    else
        echo "❌ خطا در ایجاد جدول!"
        exit 1
    fi
fi

echo ""
echo "✅ همه چیز آماده است!"
echo ""
echo "🌐 برنامه در حال اجرا..."
echo "📍 آدرس پنل ادمین: http://localhost:${PORT:-10000}/admin"
echo "🤖 آدرس webhook ربات: http://localhost:${PORT:-10000}/bot"
echo ""
echo "برای توقف برنامه، Ctrl+C را فشار دهید"
echo ""
echo "═══════════════════════════════════════════════════════════"

# اجرای برنامه
python3 main.py

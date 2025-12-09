#!/usr/bin/env python3
"""
اسکریپت ایجاد جدول rahnama در PostgreSQL
"""
import psycopg2
import os

# دریافت URL دیتابیس از متغیر محیطی
DATABASE_URL = os.environ.get("DATABASE_URL")

if not DATABASE_URL:
    print("❌ خطا: متغیر محیطی DATABASE_URL تنظیم نشده است!")
    print("\nبرای تنظیم از دستور زیر استفاده کنید:")
    print('export DATABASE_URL="postgresql://username:password@host:port/database"')
    exit(1)

try:
    # اتصال به دیتابیس
    print("🔄 در حال اتصال به دیتابیس...")
    conn = psycopg2.connect(DATABASE_URL)
    cursor = conn.cursor()
    
    # ایجاد جدول rahnama
    print("🔄 در حال ایجاد جدول rahnama...")
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS rahnama (
            id SERIAL PRIMARY KEY,
            guide_name VARCHAR(255) NOT NULL,
            guide_national_id VARCHAR(10) NOT NULL,
            enter_date VARCHAR(50) NOT NULL,
            exit_date VARCHAR(50) NOT NULL,
            city VARCHAR(255) NOT NULL,
            hotel_name VARCHAR(255) NOT NULL,
            fixed_manager_name VARCHAR(255) NOT NULL,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    ''')
    
    # ایجاد ایندکس برای جستجوی سریعتر بر اساس کد ملی
    cursor.execute('''
        CREATE INDEX IF NOT EXISTS idx_guide_national_id 
        ON rahnama(guide_national_id)
    ''')
    
    conn.commit()
    
    print("✅ جدول rahnama با موفقیت ایجاد شد!")
    
    # نمایش ساختار جدول
    cursor.execute('''
        SELECT column_name, data_type, character_maximum_length, is_nullable
        FROM information_schema.columns
        WHERE table_name = 'rahnama'
        ORDER BY ordinal_position
    ''')
    
    columns = cursor.fetchall()
    print("\n📋 ساختار جدول rahnama:")
    print("-" * 80)
    for col in columns:
        col_name, data_type, max_length, nullable = col
        length_info = f"({max_length})" if max_length else ""
        nullable_info = "NULL" if nullable == "YES" else "NOT NULL"
        print(f"  • {col_name:<25} {data_type}{length_info:<20} {nullable_info}")
    
    # بررسی تعداد رکوردهای موجود
    cursor.execute("SELECT COUNT(*) FROM rahnama")
    count = cursor.fetchone()[0]
    print(f"\n📊 تعداد رکوردهای موجود: {count}")
    
    cursor.close()
    conn.close()
    
    print("\n✅ عملیات با موفقیت انجام شد!")
    
except psycopg2.Error as e:
    print(f"❌ خطا در اتصال یا ایجاد جدول: {e}")
    exit(1)
except Exception as e:
    print(f"❌ خطای غیرمنتظره: {e}")
    exit(1)

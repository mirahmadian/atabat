# 🚀 راهنمای سریع شروع کار

این راهنما برای شروع سریع پروژه در محیط محلی است.

---

## ⚡ شروع سریع با Docker (توصیه می‌شود)

### پیش‌نیاز:
- Docker و Docker Compose نصب شده باشد

### مراحل:

```bash
# 1. کلون پروژه (اگر از قبل ندارید)
git clone https://github.com/mirahmadian/atabat.git
cd atabat

# 2. تنظیم توکن ربات بله (اختیاری)
export BOT_API_TOKEN="your_bale_bot_token"

# 3. اجرای پروژه با Docker Compose
docker-compose up -d

# 4. مشاهده لاگ‌ها
docker-compose logs -f web

# 5. دسترسی به برنامه
# پنل ادمین: http://localhost:10000/admin
# Webhook: http://localhost:10000/bot
```

### دستورات مفید Docker:

```bash
# توقف سرویس‌ها
docker-compose down

# توقف و حذف داده‌ها
docker-compose down -v

# مشاهده وضعیت سرویس‌ها
docker-compose ps

# اجرای دستور در کانتینر
docker-compose exec web python init_db.py

# دسترسی به shell کانتینر
docker-compose exec web bash

# دسترسی به PostgreSQL
docker-compose exec db psql -U atabat_user -d atabat_db
```

---

## 🔧 شروع بدون Docker

### پیش‌نیازها:
- Python 3.8+
- PostgreSQL 12+

### مراحل:

```bash
# 1. کلون پروژه
git clone https://github.com/mirahmadian/atabat.git
cd atabat

# 2. نصب وابستگی‌ها
pip install -r requirements.txt

# 3. راه‌اندازی PostgreSQL و ایجاد دیتابیس
# (بسته به سیستم عامل متفاوت است - به DEPLOYMENT_GUIDE.md مراجعه کنید)

# 4. کپی فایل محیطی
cp .env.example .env

# 5. ویرایش .env و تنظیم مقادیر:
# - DATABASE_URL
# - BOT_API_TOKEN

# 6. اجرای اسکریپت راه‌اندازی
./run_local.sh
```

یا به صورت دستی:

```bash
# تنظیم متغیرهای محیطی
export DATABASE_URL="postgresql://user:pass@localhost:5432/atabat_db"
export BOT_API_TOKEN="your_bot_token"

# ایجاد جدول دیتابیس
python init_db.py

# اجرای برنامه
python main.py
```

---

## 🧪 تست عملکرد

### 1. تست پنل ادمین:
```bash
# باز کردن در مرورگر
open http://localhost:10000/admin
```

### 2. تست Webhook:
```bash
curl -X POST http://localhost:10000/bot \
  -H "Content-Type: application/json" \
  -d '{
    "message": {
      "text": "/start",
      "chat": {"id": 123456789}
    }
  }'
```

### 3. افزودن داده تست:
```python
# دسترسی به Python shell
python3

# اجرای کد
import psycopg2
import os

conn = psycopg2.connect(os.environ['DATABASE_URL'])
cursor = conn.cursor()

cursor.execute("""
    INSERT INTO rahnama (guide_name, guide_national_id, enter_date, exit_date, city, hotel_name, fixed_manager_name)
    VALUES (%s, %s, %s, %s, %s, %s, %s)
""", ('علی محمدی', '1234567890', '1402/10/15', '1402/10/20', 'مشهد', 'هتل تست', 'مدیر تست'))

conn.commit()
conn.close()
print("✅ داده تست اضافه شد")
```

### 4. تست جستجو با کد ملی:
- وارد ربات بله شوید
- کد ملی `1234567890` را ارسال کنید
- باید اطلاعات راهنما نمایش داده شود

---

## 📱 استقرار سریع

### Liara:
```bash
# نصب CLI
npm install -g @liara/cli

# ورود
liara login

# دیپلوی
liara deploy --app atabat-bot --platform python
```

### Heroku:
```bash
# نصب CLI از heroku.com/cli

# ورود
heroku login

# ایجاد و دیپلوی
heroku create atabat-bot
heroku addons:create heroku-postgresql:mini
git push heroku main
heroku run python init_db.py
```

---

## 🔗 لینک‌های مفید

- 📚 [راهنمای کامل استقرار](DEPLOYMENT_GUIDE.md)
- 🐛 [گزارش مشکلات](https://github.com/mirahmadian/atabat/issues)
- 📖 [مستندات API بله](https://dev.bale.ai/)

---

## ⚠️ نکات مهم

1. **امنیت**: حتماً توکن ربات و رمز عبور دیتابیس را تغییر دهید
2. **Production**: در محیط تولید از `gunicorn` یا `uwsgi` استفاده کنید
3. **HTTPS**: برای webhook بله حتماً HTTPS فعال باشد
4. **بک‌آپ**: به طور منظم از دیتابیس بک‌آپ بگیرید

---

## 🆘 کمک

مشکل دارید؟ 
1. لاگ‌ها را بررسی کنید
2. فایل [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md) را مطالعه کنید
3. در GitHub یک Issue باز کنید

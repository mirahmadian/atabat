# 🤖 atabat - ربات ارزشیابی مدیران ثابت در بله

<div dir="rtl">

## 📖 توضیحات

این پروژه یک **بات هوشمند برای مدیریت و پیگیری اطلاعات راهنمایان مسافرتی** است که از طریق پلتفرم پیام‌رسان **بله** کار می‌کند. این سیستم به مدیران و راهنمایان کمک می‌کند تا به راحتی اطلاعات ماموریت‌های خود را مدیریت و دریافت کنند.

## ✨ امکانات

### 🎯 پنل مدیریت وب
- ✅ مشاهده لیست کامل راهنماها و ماموریت‌ها
- ✅ افزودن راهنمای جدید
- ✅ ویرایش اطلاعات راهنماها
- ✅ حذف رکوردها
- ✅ رابط کاربری فارسی و کاربرپسند

### 🤖 ربات بله
- ✅ پاسخگویی خودکار به دستور `/start`
- ✅ جستجوی اطلاعات با کد ملی (10 رقمی)
- ✅ نمایش اطلاعات کامل ماموریت شامل:
  - نام مدیر راهنما
  - نام هتل
  - مدیر ثابت
  - تاریخ‌های ورود و خروج
  - شهر

### 💾 پایگاه داده
- ✅ ذخیره‌سازی امن در PostgreSQL
- ✅ ایندکس‌گذاری برای جستجوی سریع
- ✅ پشتیبانی از اطلاعات تاریخی

## 🚀 راه‌اندازی سریع

### با Docker (توصیه می‌شود) 🐳

```bash
# کلون پروژه
git clone https://github.com/mirahmadian/atabat.git
cd atabat

# اجرا با Docker Compose
docker-compose up -d

# مشاهده لاگ‌ها
docker-compose logs -f
```

پس از اجرا:
- 🌐 پنل ادمین: http://localhost:10000/admin
- 🤖 Webhook: http://localhost:10000/bot

### بدون Docker 💻

```bash
# 1. نصب وابستگی‌ها
pip install -r requirements.txt

# 2. تنظیم متغیرهای محیطی
cp .env.example .env
# ویرایش .env و تنظیم DATABASE_URL و BOT_API_TOKEN

# 3. اجرای اسکریپت راه‌اندازی
./run_local.sh
```

## 📚 مستندات

### راهنماهای موجود:
- 📘 **[QUICK_START.md](QUICK_START.md)** - شروع سریع (5 دقیقه)
- 📗 **[DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md)** - راهنمای کامل استقرار
- 📙 **این فایل (README.md)** - نمای کلی پروژه

## 🛠 تکنولوژی‌ها

| بخش | تکنولوژی |
|-----|----------|
| **Backend** | Python 3.11, Flask |
| **Database** | PostgreSQL 14 |
| **Messaging** | Bale API |
| **Deployment** | Docker, Gunicorn |
| **Frontend** | HTML, CSS, Jinja2 |

## 📦 ساختار پروژه

```
atabat/
├── main.py                 # فایل اصلی برنامه Flask
├── init_db.py             # اسکریپت ایجاد جدول دیتابیس
├── check_db.py            # بررسی وضعیت دیتابیس
├── requirements.txt       # وابستگی‌های Python
├── Procfile               # پیکربندی Heroku
├── liara.json            # پیکربندی Liara
├── Dockerfile            # تصویر Docker
├── docker-compose.yml    # تنظیمات Docker Compose
├── run_local.sh          # اسکریپت راه‌اندازی محلی
├── .env.example          # نمونه متغیرهای محیطی
├── templates/            # قالب‌های HTML
│   ├── admin_layout.html
│   ├── admin_index.html
│   └── admin_form.html
├── QUICK_START.md        # راهنمای شروع سریع
├── DEPLOYMENT_GUIDE.md   # راهنمای استقرار کامل
└── README.md             # این فایل
```

## 🔧 تنظیمات

### متغیرهای محیطی

```bash
# PostgreSQL Database URL
DATABASE_URL=postgresql://user:password@host:port/database

# Bale Bot API Token
BOT_API_TOKEN=your_bot_token_here

# Application Port (optional)
PORT=10000
```

### دریافت توکن ربات بله

1. وارد بله شوید
2. ربات `@BotFather` را جستجو کنید
3. دستور `/newbot` را ارسال کنید
4. نام و username ربات را وارد کنید
5. توکن API را دریافت کنید

## 🌐 استقرار در Production

### Liara ☁️

```bash
# نصب Liara CLI
npm install -g @liara/cli

# ورود به حساب
liara login

# دیپلوی پروژه
liara deploy --app atabat-bot --platform python

# تنظیم متغیرهای محیطی
liara env:set DATABASE_URL="your_db_url" --app atabat-bot
liara env:set BOT_API_TOKEN="your_token" --app atabat-bot
```

### Heroku 🚂

```bash
# ایجاد برنامه
heroku create atabat-bot

# افزودن PostgreSQL
heroku addons:create heroku-postgresql:mini

# تنظیم توکن
heroku config:set BOT_API_TOKEN="your_token"

# دیپلوی
git push heroku main

# ایجاد جدول
heroku run python init_db.py
```

## 🔗 تنظیم Webhook ربات بله

پس از استقرار، webhook را تنظیم کنید:

```bash
curl -X POST "https://api.bale.ai/bot/v1/webhook/set" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_BOT_TOKEN" \
  -d '{
    "url": "https://your-app-url.com/bot"
  }'
```

## 🧪 تست

### تست پنل ادمین
```bash
curl http://localhost:10000/admin
```

### تست Webhook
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

### تست جستجو با کد ملی
- وارد ربات بله شوید
- کد ملی 10 رقمی خود را ارسال کنید
- اطلاعات ماموریت نمایش داده می‌شود

## 📊 API Endpoints

| Endpoint | Method | توضیحات |
|----------|--------|---------|
| `/admin` | GET | صفحه اصلی پنل ادمین |
| `/admin/add` | GET/POST | افزودن راهنمای جدید |
| `/admin/edit/<id>` | GET/POST | ویرایش راهنما |
| `/admin/delete/<id>` | POST | حذف راهنما |
| `/bot` | POST | Webhook ربات بله |

## 🔐 امنیت

### توصیه‌های امنیتی:

1. ✅ توکن ربات را محرمانه نگه دارید
2. ✅ از رمز عبور قوی برای PostgreSQL استفاده کنید
3. ✅ SSL/HTTPS را در production فعال کنید
4. ✅ احراز هویت به پنل ادمین اضافه کنید
5. ✅ به‌روزرسانی‌های امنیتی را نصب کنید
6. ✅ از `.env` برای متغیرهای حساس استفاده کنید
7. ✅ `.env` را در `.gitignore` قرار دهید

## 🐛 عیب‌یابی

### مشکلات رایج:

**خطای اتصال به دیتابیس:**
```bash
# بررسی اتصال
psql $DATABASE_URL -c "SELECT version();"
```

**خطای ماژول‌ها:**
```bash
# نصب مجدد
pip install --upgrade -r requirements.txt
```

**مشاهده لاگ‌ها:**
```bash
# Docker
docker-compose logs -f

# Liara
liara logs --app atabat-bot

# Heroku
heroku logs --tail
```

## 🤝 مشارکت

برای مشارکت در پروژه:

1. Fork کنید
2. یک branch جدید بسازید (`git checkout -b feature/AmazingFeature`)
3. تغییرات را commit کنید (`git commit -m 'Add some AmazingFeature'`)
4. Push کنید (`git push origin feature/AmazingFeature`)
5. یک Pull Request باز کنید

## 📝 لایسنس

این پروژه تحت لایسنس MIT منتشر شده است.

## 📞 پشتیبانی

- 🐛 **گزارش باگ**: [GitHub Issues](https://github.com/mirahmadian/atabat/issues)
- 📧 **ایمیل**: در صفحه پروفایل GitHub
- 📖 **مستندات بله**: [dev.bale.ai](https://dev.bale.ai/)

## 🙏 تشکر

از تمامی کسانی که در توسعه این پروژه مشارکت کرده‌اند، تشکر می‌کنیم.

## 🔄 آخرین به‌روزرسانی‌ها

- ✅ افزودن Docker Support
- ✅ راهنماهای کامل استقرار
- ✅ اسکریپت‌های خودکار راه‌اندازی
- ✅ بهبود امنیت و مدیریت محیطی

---

**ساخته شده با ❤️ برای جامعه توسعه‌دهندگان ایرانی**

</div>

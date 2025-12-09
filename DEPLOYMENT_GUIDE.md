# 🚀 راهنمای کامل استقرار پروژه atabat

این راهنما شامل تمام مراحل لازم برای راه‌اندازی و استقرار پروژه بات ارزشیابی مدیران ثابت در بله است.

---

## 📋 فهرست مطالب
1. [پیش‌نیازها](#پیشنیازها)
2. [راه‌اندازی محلی](#راهاندازی-محلی)
3. [استقرار در Liara](#استقرار-در-liara)
4. [استقرار در Heroku](#استقرار-در-heroku)
5. [پیکربندی ربات بله](#پیکربندی-ربات-بله)
6. [عیب‌یابی](#عیبیابی)

---

## 🔧 پیش‌نیازها

### نرم‌افزارهای مورد نیاز:
- Python 3.8 یا بالاتر
- PostgreSQL 12 یا بالاتر
- Git
- حساب کاربری در Liara یا Heroku (برای استقرار)
- توکن ربات بله (از BotFather بله)

### دریافت توکن ربات بله:
1. وارد بله شوید
2. ربات `@BotFather` را جستجو کنید
3. دستور `/newbot` را ارسال کنید
4. نام و username ربات را وارد کنید
5. توکن API را کپی کنید

---

## 🏠 راه‌اندازی محلی

### مرحله 1: کلون پروژه
```bash
git clone https://github.com/mirahmadian/atabat.git
cd atabat
```

### مرحله 2: نصب وابستگی‌ها
```bash
pip install -r requirements.txt
```

### مرحله 3: راه‌اندازی PostgreSQL

#### در Linux/Ubuntu:
```bash
# نصب PostgreSQL
sudo apt update
sudo apt install postgresql postgresql-contrib

# راه‌اندازی سرویس
sudo systemctl start postgresql
sudo systemctl enable postgresql

# ایجاد دیتابیس و کاربر
sudo -u postgres psql
```

در محیط PostgreSQL:
```sql
CREATE DATABASE atabat_db;
CREATE USER atabat_user WITH PASSWORD 'your_secure_password';
GRANT ALL PRIVILEGES ON DATABASE atabat_db TO atabat_user;
\q
```

#### در macOS:
```bash
# نصب با Homebrew
brew install postgresql@14
brew services start postgresql@14

# ایجاد دیتابیس
psql postgres
```

در محیط PostgreSQL:
```sql
CREATE DATABASE atabat_db;
CREATE USER atabat_user WITH PASSWORD 'your_secure_password';
GRANT ALL PRIVILEGES ON DATABASE atabat_db TO atabat_user;
\q
```

#### در Windows:
1. دانلود و نصب PostgreSQL از [postgresql.org](https://www.postgresql.org/download/windows/)
2. استفاده از pgAdmin برای ایجاد دیتابیس و کاربر

### مرحله 4: تنظیم متغیرهای محیطی

ایجاد فایل `.env`:
```bash
cat > .env << EOF
DATABASE_URL=postgresql://atabat_user:your_secure_password@localhost:5432/atabat_db
BOT_API_TOKEN=6616020:CAwP1U9uX7ibGLXM17Cb9BztVy97pZUUXnDWvIjX
PORT=10000
EOF
```

### مرحله 5: ایجاد جدول دیتابیس
```bash
export DATABASE_URL="postgresql://atabat_user:your_secure_password@localhost:5432/atabat_db"
python init_db.py
```

### مرحله 6: اجرای برنامه
```bash
export DATABASE_URL="postgresql://atabat_user:your_secure_password@localhost:5432/atabat_db"
python main.py
```

برنامه روی `http://localhost:10000` اجرا می‌شود.

### تست پنل ادمین:
مرورگر را باز کنید و به آدرس زیر بروید:
```
http://localhost:10000/admin
```

---

## ☁️ استقرار در Liara

### مرحله 1: نصب Liara CLI
```bash
npm install -g @liara/cli
```

### مرحله 2: ورود به Liara
```bash
liara login
```

### مرحله 3: ایجاد برنامه
```bash
liara create --app atabat-bot --platform python
```

### مرحله 4: ایجاد دیتابیس PostgreSQL در Liara
1. وارد داشبورد Liara شوید
2. بخش "دیتابیس‌ها" را انتخاب کنید
3. روی "ایجاد دیتابیس" کلیک کنید
4. PostgreSQL را انتخاب کنید
5. نام دیتابیس: `atabat-db`
6. پس از ایجاد، اطلاعات اتصال را یادداشت کنید

### مرحله 5: تنظیم متغیرهای محیطی
```bash
liara env:set DATABASE_URL="postgresql://username:password@host:port/database" --app atabat-bot
liara env:set BOT_API_TOKEN="YOUR_BALE_BOT_TOKEN" --app atabat-bot
```

### مرحله 6: اجرای اسکریپت init برای ایجاد جدول
پس از استقرار، به shell برنامه متصل شوید:
```bash
liara shell --app atabat-bot
python init_db.py
exit
```

### مرحله 7: دیپلوی پروژه
```bash
liara deploy --app atabat-bot --platform python
```

### URL برنامه شما:
```
https://atabat-bot.liara.run
```

---

## 🚢 استقرار در Heroku

### مرحله 1: نصب Heroku CLI
دانلود از [heroku.com/cli](https://devcenter.heroku.com/articles/heroku-cli)

### مرحله 2: ورود به Heroku
```bash
heroku login
```

### مرحله 3: ایجاد برنامه
```bash
heroku create atabat-bot
```

### مرحله 4: افزودن PostgreSQL
```bash
heroku addons:create heroku-postgresql:mini
```

این دستور به صورت خودکار متغیر `DATABASE_URL` را تنظیم می‌کند.

### مرحله 5: تنظیم توکن بله
```bash
heroku config:set BOT_API_TOKEN="YOUR_BALE_BOT_TOKEN"
```

### مرحله 6: دیپلوی
```bash
git push heroku main
```

یا اگر روی برنچ دیگری هستید:
```bash
git push heroku your-branch:main
```

### مرحله 7: ایجاد جدول دیتابیس
```bash
heroku run python init_db.py
```

### مرحله 8: مشاهده لاگ‌ها
```bash
heroku logs --tail
```

### URL برنامه شما:
```bash
heroku open
```

یا:
```
https://atabat-bot.herokuapp.com
```

---

## 🤖 پیکربندی ربات بله

### تنظیم Webhook

پس از استقرار، باید webhook ربات را تنظیم کنید:

```bash
curl -X POST "https://api.bale.ai/bot/v1/webhook/set" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_BOT_TOKEN" \
  -d '{
    "url": "https://your-app-url.com/bot"
  }'
```

جایگزین کنید:
- `YOUR_BOT_TOKEN`: توکن ربات بله شما
- `your-app-url.com`: آدرس برنامه مستقر شده (Liara یا Heroku)

### بررسی وضعیت Webhook:
```bash
curl -X GET "https://api.bale.ai/bot/v1/webhook/info" \
  -H "Authorization: Bearer YOUR_BOT_TOKEN"
```

### تست ربات:
1. وارد بله شوید
2. ربات خود را جستجو کنید (با username که دادید)
3. دستور `/start` را ارسال کنید
4. کد ملی 10 رقمی تست کنید

---

## 🛠 عیب‌یابی

### خطای اتصال به دیتابیس:
```bash
# بررسی اتصال PostgreSQL
psql $DATABASE_URL -c "SELECT version();"

# یا در Heroku:
heroku pg:psql
```

### خطای ایمپورت ماژول:
```bash
# نصب مجدد وابستگی‌ها
pip install --upgrade -r requirements.txt
```

### بررسی لاگ‌ها:

**Liara:**
```bash
liara logs --app atabat-bot
```

**Heroku:**
```bash
heroku logs --tail --app atabat-bot
```

### خطای Webhook:
1. مطمئن شوید URL برنامه در دسترس است
2. SSL certificate معتبر داشته باشید
3. endpoint `/bot` در دسترس باشد

### تست دستی endpoint:
```bash
curl -X POST https://your-app-url.com/bot \
  -H "Content-Type: application/json" \
  -d '{
    "message": {
      "text": "/start",
      "chat": {"id": 123456789}
    }
  }'
```

---

## 📊 استفاده از پنل ادمین

### دسترسی به پنل:
```
https://your-app-url.com/admin
```

### عملیات‌های موجود:
- ✅ مشاهده لیست تمام راهنماها
- ✅ افزودن راهنمای جدید
- ✅ ویرایش اطلاعات راهنما
- ✅ حذف راهنما

### فیلدهای الزامی:
- نام مدیر راهنما
- کد ملی (10 رقم)
- تاریخ ورود
- تاریخ خروج
- شهر
- نام هتل
- نام مدیر ثابت

---

## 🔐 امنیت

### توصیه‌های امنیتی:

1. **توکن ربات را محرمانه نگه دارید**
2. **از رمز عبور قوی برای PostgreSQL استفاده کنید**
3. **SSL/HTTPS را فعال کنید**
4. **دسترسی به پنل ادمین را محدود کنید** (با اضافه کردن authentication)
5. **به‌روزرسانی‌های امنیتی را نصب کنید**

### افزودن احراز هویت به پنل ادمین:
```python
from functools import wraps
from flask import request, Response

def check_auth(username, password):
    return username == 'admin' and password == 'your_secure_password'

def authenticate():
    return Response(
        'Authentication required', 401,
        {'WWW-Authenticate': 'Basic realm="Login Required"'})

def requires_auth(f):
    @wraps(f)
    def decorated(*args, **kwargs):
        auth = request.authorization
        if not auth or not check_auth(auth.username, auth.password):
            return authenticate()
        return f(*args, **kwargs)
    return decorated

# استفاده:
@app.route("/admin")
@requires_auth
def admin_index():
    # ...
```

---

## 📞 پشتیبانی

در صورت بروز مشکل:
1. لاگ‌های برنامه را بررسی کنید
2. GitHub Issues: https://github.com/mirahmadian/atabat/issues
3. مستندات بله: https://dev.bale.ai/

---

## 📝 لایسنس

این پروژه تحت لایسنس MIT منتشر شده است.

---

**نکته مهم:** قبل از استفاده در محیط تولید، حتماً:
- توکن‌ها و رمزهای عبور را تغییر دهید
- احراز هویت به پنل ادمین اضافه کنید
- بک‌آپ منظم از دیتابیس بگیرید

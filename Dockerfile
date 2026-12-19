
FROM php:8.2-cli

# تثبيت أدوات النظام وإضافات PHP المطلوبة لـ Laravel و MySQL
RUN apt-get update && apt-get install -y \
    git unzip libzip-dev libpng-dev libonig-dev libxml2-dev \
    && docker-php-ext-install pdo_mysql mbstring zip exif pcntl bcmath gd

# نسخ أداة إدارة الحزم Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# تحديد مجلد العمل ونسخ ملفات المشروع
WORKDIR /app
COPY . .

# تثبيت حزم Laravel بدون حزم التطوير لتسريع الأداء
RUN composer install --no-dev --optimize-autoloader

# أمر التشغيل الافتراضي لبناء الجداول وتشغيل الخادم
CMD php artisan migrate --seed --force && php artisan serve --host=0.0.0.0 --port=${PORT:-8000}

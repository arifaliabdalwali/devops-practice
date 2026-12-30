# DevOps Practice

مشروع تدريب عملي على CI/CD وDocker باستخدام ASP.NET Core.

## ما تم بناؤه
- بناء واختبار تلقائي عند كل push باستخدام GitHub Actions
- نشر تلقائي إلى Azure App Service
- بيئتان منفصلتان: Staging من فرع develop وProduction من فرع main
- حماية فرع main باشتراط Pull Request ونجاح فحص البناء
- أسرار ومتغيرات بيئة دون كشف قيمها، مع نقطة تحقق /config-check
- تشغيل محلي كامل بـ Docker Compose: التطبيق مع SQL Server

## التشغيل المحلي
1. أنشئ ملف .env محليًا فيه سطر واحد: MSSQL_SA_PASSWORD=كلمة-مرور-قوية
2. شغّل: docker compose up --build -d
3. افتح: http://localhost:8080/config-check
4. للإيقاف: docker compose down

## التقنيات
ASP.NET Core (.NET 11) - GitHub Actions - Azure App Service - Docker Compose - SQL Server 2022

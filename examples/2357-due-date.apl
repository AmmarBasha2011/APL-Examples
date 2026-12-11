# مثال 2357 — تاريخ استحقاق الفاتورة
# Invoice due date
# Demonstrates: تواريخ، timedelta، تنسيق
#
# Run:  python apl.py examples/2357-due-date.apl

# الفاتورة بتستحق بعد عدد أيام من الإصدار.
# بنحسب التاريخ ونطبع باقي الأيام.

import datetime

دالة استحقاق(إصدار, أيام):
    موعد = إصدار + datetime.timedelta(days=أيام)
    باقي = (موعد - datetime.date.today()).days
    ارجع (موعد, باقي)

ن = استحقاق(datetime.date(2026, 12, 1), 30)
اطبع(ن[0])
اطبع("باقي", ن[1], "يوم")

# مثال 2725 — تنظيف الخزان
# Cleaning the water tank
# Demonstrates: مرافق، مواعيد، تذكير
#
# Run:  python apl.py examples/2725-tank-cleaning.apl

# الخزان بيتنظف كل 6 شهور. بنحسب التاريخ الجاي.

import datetime

دالة التالي(آخر, شهور):
    شهر = آخر.month + شهور
    سنة = آخر.year
    لو شهر > 12:
        شهر = شهر - 12
        سنة = سنة + 1
    ارجع str(شهر) + "/" + str(سنة)

اطبع("التنظيف الجاي:", التالي(datetime.date(2026, 8, 15), 6))

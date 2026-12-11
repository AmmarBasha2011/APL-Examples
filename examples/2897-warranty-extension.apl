# مثال 2897 — تمديد الضمان
# Warranty extension
# Demonstrates: ضمان، عروض، شروط
#
# Run:  python apl.py examples/2897-warranty-extension.apl

# التمديد متاح لو الجهاز لسه تحت الضمان الأصلي.

import datetime

دالة متاح(شراء, اليوم, شهور_أصلية):
    سنة = شراء.year + شهور_أصلية // 12
    شهر = شراء.month + شهور_أصلية % 12
    حد = datetime.date(سنة, شهر, شراء.day)
    لو اليوم <= حد:
        ارجع "متاح"
    ارجع "فات الوقت"

اطبع(متاح(datetime.date(2026, 6, 1), datetime.date(2026, 12, 11), 24))
اطبع(متاح(datetime.date(2024, 6, 1), datetime.date(2026, 12, 11), 24))

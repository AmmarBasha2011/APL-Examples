# مثال 2958 — مدة الضمان التعاقدي
# A contractual warranty period
# Demonstrates: عقود، ضمان، تواريخ
#
# Run:  python apl.py examples/2958-warranty-period.apl

# الضمان 12 شهر من التسليم، وأي إصلاح بيمدد الضمان للأجزاء المتغيرة 3 شهور.

import datetime

دالة حالة(تسليم, اليوم):
    نهاية = datetime.date(تسليم.year + 1, تسليم.month, تسليم.day)
    لو اليوم <= نهاية:
        ارجع "تحت الضمان"
    ارجع "انتهى"

اطبع(حالة(datetime.date(2026, 6, 1), datetime.date(2026, 12, 11)))
اطبع(حالة(datetime.date(2025, 6, 1), datetime.date(2026, 12, 11)))

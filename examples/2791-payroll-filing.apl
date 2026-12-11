# مثال 2791 — موعد إقرار المرتبات
# Payroll filing deadline
# Demonstrates: ضرائب، مواعيد، التزام
#
# Run:  python apl.py examples/2791-payroll-filing.apl

# الإقرار الشهري بيتقدم قبل يوم 15 من الشهر اللي بعده.

import datetime

دالة حالة(اليوم):
    لو اليوم.day <= 15:
        ارجع "في الميعاد"
    ارجع "متأخر " + str(اليوم.day - 15) + " يوم"

اطبع(حالة(datetime.date(2026, 12, 10)))
اطبع(حالة(datetime.date(2026, 12, 20)))

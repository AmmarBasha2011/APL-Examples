# مثال 2704 — صلاحية عرض السعر
# Quotation validity
# Demonstrates: عروض، تواريخ، مبيعات
#
# Run:  python apl.py examples/2704-quotation-validity.apl

# العرض صالح 15 يوم، وبعده لازم إعادة تسعير.

import datetime

دالة حالة(عرض, اليوم):
    فرق = (اليوم - عرض).days
    لو فرق <= 15:
        ارجع "صالح"
    ارجع "منتهي — أعد التسعير"

اطبع(حالة(datetime.date(2026, 12, 5), datetime.date(2026, 12, 11)))
اطبع(حالة(datetime.date(2026, 11, 20), datetime.date(2026, 12, 11)))

# مثال 2703 — قايمة أسعار قديمة
# An outdated price list
# Demonstrates: أسعار، تواريخ، تحقق
#
# Run:  python apl.py examples/2703-price-list-age.apl

# قايمة الأسعار صالحة 30 يوم. بعد كده لازم تتحدث قبل الطباعة.

import datetime

دالة حالة(تاريخ, اليوم):
    فرق = (اليوم - تاريخ).days
    لو فرق > 30:
        ارجع "قديمة — حدّثها"
    ارجع "صالحة: باقي " + str(30 - فرق) + " يوم"

اطبع(حالة(datetime.date(2026, 12, 1), datetime.date(2026, 12, 11)))
اطبع(حالة(datetime.date(2026, 10, 1), datetime.date(2026, 12, 11)))

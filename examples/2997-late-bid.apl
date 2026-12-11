# مثال 2997 — عرض متأخر
# A late bid
# Demonstrates: مناقصات، مواعيد، قواعد
#
# Run:  python apl.py examples/2997-late-bid.apl

# العرض المتأخر عن الموعد بيترفض مهما كان سعره.

import datetime

دالة قرار(موعد, وصول):
    لو وصول > موعد:
        ارجع "مرفوض: متأخر"
    ارجع "مقبول"

اطبع(قرار(datetime.date(2026, 12, 15), datetime.date(2026, 12, 14)))
اطبع(قرار(datetime.date(2026, 12, 15), datetime.date(2026, 12, 16)))

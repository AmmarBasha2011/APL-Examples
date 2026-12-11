# مثال 2788 — صلاحية العرض الوظيفي
# Offer expiry
# Demonstrates: توظيف، مواعيد، قرارات
#
# Run:  python apl.py examples/2788-offer-expiry.apl

# العرض صالح 7 أيام، وبعده بيتلغي تلقائيًا.

import datetime

دالة حالة(إرسال, اليوم):
    فرق = (اليوم - إرسال).days
    لو فرق > 7:
        ارجع "منتهي"
    ارجع "باقي " + str(7 - فرق) + " يوم"

اطبع(حالة(datetime.date(2026, 12, 8), datetime.date(2026, 12, 11)))
اطبع(حالة(datetime.date(2026, 11, 30), datetime.date(2026, 12, 11)))

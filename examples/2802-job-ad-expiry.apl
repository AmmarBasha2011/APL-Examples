# مثال 2802 — صلاحية إعلان الوظيفة
# Job advert expiry
# Demonstrates: توظيف، مواعيد، تحقق
#
# Run:  python apl.py examples/2802-job-ad-expiry.apl

# الإعلان شغال 21 يوم، وبعده بيتقفل والطلبات بتتقفل معاه.

import datetime

دالة حالة(نشر, اليوم):
    فرق = (اليوم - نشر).days
    لو فرق >= 21:
        ارجع "مقفول"
    ارجع "شغال: باقي " + str(21 - فرق) + " يوم"

اطبع(حالة(datetime.date(2026, 12, 1), datetime.date(2026, 12, 11)))
اطبع(حالة(datetime.date(2026, 11, 15), datetime.date(2026, 12, 11)))

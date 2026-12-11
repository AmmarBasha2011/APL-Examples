# مثال 2974 — إخطار عدم التجديد
# Notice of non-renewal
# Demonstrates: عقود، مواعيد، تحقق
#
# Run:  python apl.py examples/2974-renewal-notice-days.apl

# عدم التجديد محتاج إخطار 90 يوم قبل الانتهاء.

import datetime

دالة مسموح(انتهاء, اليوم):
    فرق = (انتهاء - اليوم).days
    لو فرق >= 90:
        ارجع "الإخطار في الميعاد"
    ارجع "متأخر بـ " + str(90 - فرق) + " يوم"

اطبع(مسموح(datetime.date(2027, 6, 1), datetime.date(2026, 12, 11)))
اطبع(مسموح(datetime.date(2027, 2, 1), datetime.date(2026, 12, 11)))

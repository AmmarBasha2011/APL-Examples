# مثال 2850 — انتهاء شهادة SSL
# SSL certificate expiry
# Demonstrates: ويب، أمان، مواعيد
#
# Run:  python apl.py examples/2850-cert-expiry.apl

# الشهادة بتتجدد قبل 30 يوم، والتنبيه بيتكرر كل أسبوع بعد كده.

import datetime

دالة حالة(انتهاء, اليوم):
    فرق = (انتهاء - اليوم).days
    لو فرق < 0:
        ارجع "منتهية — الموقع مش آمن"
    لو فرق <= 30:
        ارجع "جدد: باقي " + str(فرق) + " يوم"
    ارجع "سليمة"

اطبع(حالة(datetime.date(2027, 6, 1), datetime.date(2026, 12, 11)))
اطبع(حالة(datetime.date(2026, 12, 25), datetime.date(2026, 12, 11)))
اطبع(حالة(datetime.date(2026, 12, 1), datetime.date(2026, 12, 11)))

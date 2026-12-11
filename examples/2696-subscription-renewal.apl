# مثال 2696 — تجديد الاشتراك
# Renewal reminder
# Demonstrates: اشتراكات، تواريخ، قرارات
#
# Run:  python apl.py examples/2696-subscription-renewal.apl

# الاشتراك بيتجدد تلقائيًا إلا لو العميل ألغى قبل 48 ساعة.

import datetime

دالة قرار(انتهاء, اليوم, ألغى):
    لو ألغى:
        ارجع "متجددش"
    فرق = (انتهاء - اليوم).days
    لو فرق <= 2:
        ارجع "قرب يتجدد — لسه يقدر يلغي"
    ارجع "متجدد بعد " + str(فرق) + " يوم"

اطبع(قرار(datetime.date(2026, 12, 20), datetime.date(2026, 12, 11), False))
اطبع(قرار(datetime.date(2026, 12, 13), datetime.date(2026, 12, 11), False))
اطبع(قرار(datetime.date(2026, 12, 13), datetime.date(2026, 12, 11), True))

# مثال 2610 — إخطار التجديد
# Renewal notice
# Demonstrates: تواريخ، عقود، مواعيد
#
# Run:  python apl.py examples/2610-renewal-notice.apl

# العقد لازم يتجدد قبل انتهائه بـ30 يوم، وإلا بيتحول شهري.

import datetime

دالة قرار(انتهاء, اليوم):
    فرق = (انتهاء - اليوم).days
    لو فرق < 0:
        ارجع "انتهى — تحول شهري"
    لو فرق <= 30:
        ارجع "لازم تجديد خلال " + str(فرق) + " يوم"
    ارجع "لسه بدري: " + str(فرق) + " يوم"

اطبع(قرار(datetime.date(2026, 12, 25), datetime.date(2026, 12, 11)))
اطبع(قرار(datetime.date(2027, 6, 1), datetime.date(2026, 12, 11)))
اطبع(قرار(datetime.date(2026, 12, 1), datetime.date(2026, 12, 11)))

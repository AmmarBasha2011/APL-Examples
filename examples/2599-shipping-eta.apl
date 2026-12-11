# مثال 2599 — ميعاد الوصول المتوقع
# Expected delivery date
# Demonstrates: تواريخ، شحن، أيام عمل
#
# Run:  python apl.py examples/2599-shipping-eta.apl

# مدة الشحن بأيام عمل، والجمعة مش بتتحسب.

import datetime

دالة وصول(شحن, أيام):
    يوم = شحن
    عد = 0
    طالما عد < أيام:
        يوم = يوم + datetime.timedelta(days=1)
        لو يوم.weekday() != 4:
            عد = عد + 1
    ارجع يوم

دالة نص(تاريخ):
    ارجع str(تاريخ.day) + "/" + str(تاريخ.month)

اطبع("الطلب", نص(datetime.date(2026, 12, 11)), "يوصل", نص(وصول(datetime.date(2026, 12, 11), 3)))

# مثال 2651 — مدة التأشيرة
# Visa processing time
# Demonstrates: سفر، تواريخ، مواعيد
#
# Run:  python apl.py examples/2651-visa-processing.apl

# التأشيرة بتاخد 15 يوم عمل، لازم نقدم قبل السفر بوقت كافي.

import datetime

دالة آخر_يوم(سفر, أيام_عمل):
    يوم = سفر
    عد = 0
    طالما عد < أيام_عمل:
        يوم = يوم - datetime.timedelta(days=1)
        لو يوم.weekday() != 4:
            عد = عد + 1
    ارجع يوم

دالة نص(تاريخ):
    ارجع str(تاريخ.day) + "/" + str(تاريخ.month)

اطبع("آخر ميعاد تقديم:", نص(آخر_يوم(datetime.date(2027, 1, 20), 15)))

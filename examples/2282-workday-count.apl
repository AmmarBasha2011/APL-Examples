# مثال 2282 — عدد أيام العمل
# Counting working days
# Demonstrates: تواريخ، حلقات، شروط
#
# Run:  python apl.py examples/2282-workday-count.apl

# من تاريخ لتاريخ، بنعد الأيام اللي مش جمعة ولا سبت.
# العطلات الرسمية مش محسوبة هنا.

import datetime

دالة أيام_عمل(من, إلى):
    عدد = 0
    حالي = من
    طالما حالي <= إلى:
        لو حالي.weekday() not in [4, 5]:
            عدد += 1
        حالي = حالي + datetime.timedelta(days=1)
    ارجع عدد

اطبع(أيام_عمل(datetime.date(2026, 12, 6), datetime.date(2026, 12, 12)))
اطبع(أيام_عمل(datetime.date(2026, 12, 11), datetime.date(2026, 12, 11)))

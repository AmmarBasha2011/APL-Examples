# مثال 2212 — توليد نطاق تواريخ
# Generating a range of dates
# Demonstrates: تواريخ، حلقات، timedelta
#
# Run:  python apl.py examples/2212-date-range.apl

# من تاريخ لتاريخ، خطوة يوم. بنلف لحد ما نوصل للنهاية
# ونطبع كل يوم في السكة.

import datetime

دالة نطاق(من, إلى):
    ناتج = []
    حالي = من
    طالما حالي <= إلى:
        ناتج.append(حالي)
        حالي = حالي + datetime.timedelta(days=1)
    ارجع ناتج

أيام = نطاق(datetime.date(2026, 12, 10), datetime.date(2026, 12, 14))
اطبع(len(أيام), "يوم")
لكل ي في أيام:
    اطبع(ي, ي.strftime("%A"))

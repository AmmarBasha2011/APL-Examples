# مثال 2532 — رقم الدفعة
# Batch numbers
# Demonstrates: تنسيق، تواريخ، نصوص
#
# Run:  python apl.py examples/2532-batch-number.apl

# رقم الدفعة بيتكون من تاريخ الإنتاج ورقم تسلسلي.

import datetime

دالة دفعة(تاريخ, تسلسل):
    ارجع "B" + str(تاريخ.year) + str(تاريخ.month).zfill(2) + "-" + str(تسلسل).zfill(3)

اطبع(دفعة(datetime.date(2026, 12, 11), 7))
اطبع(دفعة(datetime.date(2027, 1, 3), 142))

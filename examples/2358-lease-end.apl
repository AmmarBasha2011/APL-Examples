# مثال 2358 — نهاية عقد الإيجار
# Lease end date
# Demonstrates: تواريخ، شهور، تدوير
#
# Run:  python apl.py examples/2358-lease-end.apl

# العقد سنة، وبينتهي قبل نفس اليوم من السنة الجاية.
# لو التاريخ ٢٩ فبراير، بنرجع لآخر الشهر.

import datetime

دالة نهاية(بداية, سنوات):
    سنة = بداية.year + سنوات
    لو بداية.month == 2 و بداية.day == 29:
        ارجع datetime.date(سنة, 2, 28)
    ارجع datetime.date(سنة, بداية.month, بداية.day)

اطبع(نهاية(datetime.date(2026, 3, 15), 1))
اطبع(نهاية(datetime.date(2024, 2, 29), 1))

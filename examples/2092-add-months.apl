# مثال 2092 — إضافة شهور لتاريخ
# Adding months to a date
# Demonstrates: تواريخ، timedelta، آخر يوم في الشهر
#
# Run:  python apl.py examples/2092-add-months.apl

# لو أضفت شهر على 31 يناير، مش منطقي تطلع 3 مارس.
# بنقص اليوم لآخر يوم في الشهر الجديد.

import datetime

دالة آخر_يوم(سنة, شهر):
    لو شهر == 12:
        ارجع 31
    الأول_التالي = datetime.date(سنة, شهر + 1, 1)
    ارجع (الأول_التالي - datetime.timedelta(days=1)).day

دالة أضف_شهور(تاريخ, عدد):
    شهر = تاريخ.month - 1 + عدد
    سنة = تاريخ.year + شهر // 12
    شهر = شهر % 12 + 1
    يوم = min(تاريخ.day, آخر_يوم(سنة, شهر))
    ارجع datetime.date(سنة, شهر, يوم)

اطبع(أضف_شهور(datetime.date(2026, 1, 31), 1))
اطبع(أضف_شهور(datetime.date(2024, 1, 31), 1))
اطبع(أضف_شهور(datetime.date(2026, 11, 15), 3))
اطبع(أضف_شهور(datetime.date(2026, 3, 31), -1))

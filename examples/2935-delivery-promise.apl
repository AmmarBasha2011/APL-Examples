# مثال 2935 — وعد التسليم
# Delivery promise
# Demonstrates: توصيل، مواعيد، شروط
#
# Run:  python apl.py examples/2935-delivery-promise.apl

# الوعد بيتأكد لو الطلب قبل 3 عصرًا في يوم عمل، ومدة التسليم يومين عمل.

import datetime

دالة وعد(طلب, ساعة):
    يوم = طلب
    لو ساعة >= 15:
        يوم = يوم + datetime.timedelta(days=1)
    عد = 0
    طالما عد < 2:
        يوم = يوم + datetime.timedelta(days=1)
        لو يوم.weekday() != 4:
            عد = عد + 1
    ارجع يوم

دالة نص(تاريخ):
    ارجع str(تاريخ.day) + "/" + str(تاريخ.month)

اطبع("طلب 10/12 الساعة 11:", نص(وعد(datetime.date(2026, 12, 10), 11)))
اطبع("طلب 10/12 الساعة 16:", نص(وعد(datetime.date(2026, 12, 10), 16)))

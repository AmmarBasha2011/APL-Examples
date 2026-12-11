# مثال 2585 — مدة التقادم
# The limitation deadline
# Demonstrates: تواريخ، قانون، مواعيد
#
# Run:  python apl.py examples/2585-limitation-deadline.apl

# المطالبة بتسقط بعد عدد سنين من الواقعة.
# المكتب بيحسب آخر يوم قبل ما يفتح الملف.

import datetime

دالة آخر_يوم(واقعة, سنين):
    ارجع datetime.date(واقعة.year + سنين, واقعة.month, واقعة.day)

دالة نص(تاريخ):
    ارجع str(تاريخ.day) + "/" + str(تاريخ.month) + "/" + str(تاريخ.year)

دالة حالة(واقعة, سنين, اليوم):
    حد = آخر_يوم(واقعة, سنين)
    لو اليوم > حد:
        ارجع "سقطت"
    ارجع "مفتوحة لحد " + نص(حد)

اطبع(حالة(datetime.date(2021, 3, 15), 5, datetime.date(2026, 12, 11)))
اطبع(حالة(datetime.date(2022, 6, 1), 3, datetime.date(2026, 12, 11)))

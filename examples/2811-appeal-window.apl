# مثال 2811 — مدة الاستئناف
# The appeal window
# Demonstrates: قانون، مواعيد، حساب
#
# Run:  python apl.py examples/2811-appeal-window.apl

# الاستئناف في 40 يوم من الحكم، والعد التنازلي بيبدأ من اليوم التالي.

import datetime

دالة آخر_يوم(حكم):
    ارجع حكم + datetime.timedelta(days=40)

دالة حالة(حكم, اليوم):
    حد = آخر_يوم(حكم)
    لو اليوم > حد:
        ارجع "فات ميعاد الاستئناف"
    ارجع "باقي " + str((حد - اليوم).days) + " يوم"

اطبع(حالة(datetime.date(2026, 12, 1), datetime.date(2026, 12, 11)))
اطبع(حالة(datetime.date(2026, 10, 1), datetime.date(2026, 12, 11)))

# مثال 2810 — صلاحية التوكيل
# Power of attorney validity
# Demonstrates: قانون، تواريخ، تحقق
#
# Run:  python apl.py examples/2810-poa-validity.apl

# التوكيل صالح لحد تاريخ محدد، وبعدها ممنوع الاستخدام.

import datetime

دالة صالح(حتى, اليوم):
    لو اليوم <= حتى:
        ارجع "صالح"
    ارجع "منتهي"

اطبع(صالح(datetime.date(2027, 6, 1), datetime.date(2026, 12, 11)))
اطبع(صالح(datetime.date(2026, 11, 1), datetime.date(2026, 12, 11)))

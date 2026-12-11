# مثال 2151 — الوقت النسبي بالعربي
# Relative time in Arabic
# Demonstrates: طرح تواريخ، شروط، صيغ عربية
#
# Run:  python apl.py examples/2151-relative-time-arabic.apl

# "منذ ٣ أيام" أسهل في القراءة من تاريخ كامل.
# بنحسب الفرق بالأيام ونختار الصيغة.

import datetime

دالة منذ(تاريخ):
    فرق = (datetime.date.today() - تاريخ).days
    لو فرق == 0:
        ارجع "النهاردة"
    لو فرق == 1:
        ارجع "امبارح"
    لو فرق < 11:
        ارجع "منذ " + str(فرق) + " أيام"
    لو فرق < 30:
        ارجع "منذ " + str(فرق // 7) + " أسابيع"
    ارجع "منذ " + str(فرق // 30) + " شهر"

اليوم = datetime.date.today()
اطبع(منذ(اليوم))
اطبع(منذ(اليوم - datetime.timedelta(days=1)))
اطبع(منذ(اليوم - datetime.timedelta(days=5)))
اطبع(منذ(اليوم - datetime.timedelta(days=40)))

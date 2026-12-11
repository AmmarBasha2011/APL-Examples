# مثال 2533 — مدة الصلاحية
# Shelf life
# Demonstrates: تواريخ، جمع، شروط
#
# Run:  python apl.py examples/2533-shelf-life.apl

# تاريخ الإنتاج + مدة الصلاحية بالأيام = تاريخ الانتهاء.

import datetime

دالة انتهاء(إنتاج, أيام):
    ارجع إنتاج + datetime.timedelta(days=أيام)

اطبع(انتهاء(datetime.date(2026, 12, 11), 21))
اطبع(انتهاء(datetime.date(2026, 12, 11), 180))

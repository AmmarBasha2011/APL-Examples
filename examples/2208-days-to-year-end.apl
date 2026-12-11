# مثال 2208 — الأيام الباقية في السنة
# Days left in the year
# Demonstrates: تواريخ، طرح، حسابات
#
# Run:  python apl.py examples/2208-days-to-year-end.apl

# آخر يوم في السنة 31 ديسمبر. الفرق بينه وبين النهاردة
# هو الأيام الباقية.

import datetime

دالة باقي(تاريخ):
    نهاية = datetime.date(تاريخ.year, 12, 31)
    ارجع (نهاية - تاريخ).days

اطبع(باقي(datetime.date(2026, 12, 11)))
اطبع(باقي(datetime.date(2026, 12, 31)))
اطبع(باقي(datetime.date(2026, 1, 1)))

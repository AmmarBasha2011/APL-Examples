# مثال 2207 — التاريخ الجاي ليوم معين
# The next given weekday
# Demonstrates: تواريخ، باقي القسمة، حلقات
#
# Run:  python apl.py examples/2207-next-weekday.apl

# لو النهاردة الأربع، الجمعة الجاية بعد يومين.
# weekday() بيرجع 0 للاتنين، فبنحسب الفرق بالباقي.

import datetime

دالة اليوم_الجاي(تاريخ, هدف):
    فرق = (هدف - تاريخ.weekday()) % 7
    لو فرق == 0:
        فرق = 7
    ارجع تاريخ + datetime.timedelta(days=فرق)

الجمعة = 4
اليوم = datetime.date(2026, 12, 11)
اطبع(اليوم, اليوم.strftime("%A"))
اطبع(اليوم_الجاي(اليوم, الجمعة))
اطبع(اليوم_الجاي(datetime.date(2026, 12, 18), الجمعة))

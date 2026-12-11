# مثال 2209 — رقم الأسبوع في السنة
# Week number of the year
# Demonstrates: تواريخ، strftime، حسابات
#
# Run:  python apl.py examples/2209-week-number.apl

# الأسبوع رقم كام في السنة؟ %W بيعد من أول أسبوع كامل
# يبدأ يوم الاتنين.

import datetime

دالة أسبوع(تاريخ):
    ارجع int(تاريخ.strftime("%W")) + 1

لكل ي في [datetime.date(2026, 1, 1), datetime.date(2026, 6, 15), datetime.date(2026, 12, 31)]:
    اطبع(ي, "→ الأسبوع", أسبوع(ي))

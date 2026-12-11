# مثال 2281 — العمر بالشهور
# Age in months
# Demonstrates: تواريخ، حسابات، أعداد
#
# Run:  python apl.py examples/2281-age-months.apl

# العمر بالشهور أدق من السنوات في أول سنتين.
# بنحسب من السنة والشهر واليوم.

import datetime

دالة شهور(ميلاد, اليوم):
    شهور = (اليوم.year - ميلاد.year) * 12 + (اليوم.month - ميلاد.month)
    لو اليوم.day < ميلاد.day:
        شهور -= 1
    ارجع شهور

اطبع(شهور(datetime.date(2025, 3, 10), datetime.date(2026, 12, 11)))
اطبع(شهور(datetime.date(2026, 12, 1), datetime.date(2026, 12, 11)))

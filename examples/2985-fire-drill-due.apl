# مثال 2985 — موعد تجربة الإخلاء
# Fire drill due date
# Demonstrates: سلامة، مواعيد، التزام
#
# Run:  python apl.py examples/2985-fire-drill-due.apl

# التجربة كل 6 شهور، والتقرير بيتحفظ سنتين.

import datetime

دالة مستحق(آخر, اليوم):
    فرق = (اليوم - آخر).days
    لو فرق >= 180:
        ارجع "مستحقة"
    ارجع "باقي " + str(180 - فرق) + " يوم"

اطبع(مستحق(datetime.date(2026, 5, 1), datetime.date(2026, 12, 11)))
اطبع(مستحق(datetime.date(2026, 9, 1), datetime.date(2026, 12, 11)))

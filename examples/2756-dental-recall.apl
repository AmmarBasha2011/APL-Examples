# مثال 2756 — استدعاء مريض الأسنان
# A dental recall
# Demonstrates: عيادة، مواعيد، تواريخ
#
# Run:  python apl.py examples/2756-dental-recall.apl

# كل مريض بيتستدعى كل 6 شهور من آخر زيارة.

import datetime

مرضى = [("سارة", datetime.date(2026, 3, 10)), ("عمر", datetime.date(2026, 10, 1))]

اليوم = datetime.date(2026, 12, 11)
لكل م في مرضى:
    فرق = (اليوم - م[1]).days
    لو فرق >= 180:
        اطبع("استدعي:", م[0])
    وإلا:
        اطبع("لسه:", م[0], "باقي", 180 - فرق, "يوم")

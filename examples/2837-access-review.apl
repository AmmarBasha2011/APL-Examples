# مثال 2837 — مراجعة الصلاحيات
# Quarterly access review
# Demonstrates: أمان، صلاحيات، مراجعة
#
# Run:  python apl.py examples/2837-access-review.apl

# كل حساب لازم يتأكد من مديره كل 3 شهور، وإلا بيتقفل.

import datetime

حسابات = [("سارة", datetime.date(2026, 9, 1)), ("عمر", datetime.date(2026, 6, 1))]

اليوم = datetime.date(2026, 12, 11)
لكل ح في حسابات:
    فرق = (اليوم - ح[1]).days
    لو فرق > 90:
        اطبع("اقفل:", ح[0])
    وإلا:
        اطبع("سليم:", ح[0])

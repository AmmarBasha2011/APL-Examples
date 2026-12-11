# مثال 2727 — صلاحية طفاية الحريق
# Fire extinguisher expiry
# Demonstrates: سلامة، تواريخ، مخزون
#
# Run:  python apl.py examples/2727-extinguisher-expiry.apl

# الطفاية صلاحيتها سنة، واللي قربت تخلص بتتغير.

import datetime

طفايات = [("الدور الأول", datetime.date(2026, 12, 20)), ("المخزن", datetime.date(2027, 6, 1))]

اليوم = datetime.date(2026, 12, 11)
لكل ط في طفايات:
    فرق = (ط[1] - اليوم).days
    لو فرق <= 30:
        اطبع("غيّر:", ط[0])
    وإلا:
        اطبع("سليمة:", ط[0])

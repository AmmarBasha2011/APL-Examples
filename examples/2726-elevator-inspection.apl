# مثال 2726 — فحص المصعد
# Elevator inspection
# Demonstrates: سلامة، مواعيد، تحقق
#
# Run:  python apl.py examples/2726-elevator-inspection.apl

# الفحص السنوي إجباري. اللي عدّى عليه أكتر من سنة بيتوقف.

import datetime

مصاعد = [("مصعد أ", datetime.date(2026, 2, 1)), ("مصعد ب", datetime.date(2025, 11, 1))]

اليوم = datetime.date(2026, 12, 11)
لكل م في مصاعد:
    فرق = (اليوم - م[1]).days
    لو فرق > 365:
        اطبع("وقف:", م[0], "متأخر", فرق - 365, "يوم")
    وإلا:
        اطبع("سليم:", م[0])

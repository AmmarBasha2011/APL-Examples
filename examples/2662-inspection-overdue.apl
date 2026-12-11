# مثال 2662 — فحص السلامة المتأخر
# Overdue safety inspections
# Demonstrates: مواعيد، قوائم، سلامة
#
# Run:  python apl.py examples/2662-inspection-overdue.apl

# كل موقع ليه تاريخ فحص قادم. اللي عدّى التاريخ بيتحط في قايمة المتابعة.

import datetime

مواقع = [("مخزن أ", datetime.date(2026, 11, 1)), ("مصنع ب", datetime.date(2027, 1, 15)),
          ("معرض ج", datetime.date(2026, 12, 5))]

اليوم = datetime.date(2026, 12, 11)
لكل م في مواقع:
    لو م[1] < اليوم:
        اطبع("متأخر:", م[0], (اليوم - م[1]).days, "يوم")
    وإلا:
        اطبع("سليم:", م[0])

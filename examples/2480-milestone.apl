# مثال 2480 — مراحل مشروع
# Project milestones
# Demonstrates: تواريخ، نسب، شروط
#
# Run:  python apl.py examples/2480-milestone.apl

# المشروع مقسم لمراحل بتاريخ. بنعرف إحنا في أنهي مرحلة
# وكام فاضل.

import datetime

اليوم = datetime.date(2026, 12, 11)
مراحل = [("تصميم", datetime.date(2026, 12, 5)), ("تنفيذ", datetime.date(2026, 12, 20)), ("تسليم", datetime.date(2027, 1, 10))]

لكل م في مراحل:
    فرق = (م[1] - اليوم).days
    لو فرق >= 0:
        اطبع(م[0], "بعد", فرق, "يوم")
    وإلا:
        اطبع(م[0], "خلص من", -فرق, "يوم")

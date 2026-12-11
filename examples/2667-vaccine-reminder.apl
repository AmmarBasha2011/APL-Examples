# مثال 2667 — تذكير التطعيم البيطري
# A vet reminder
# Demonstrates: بيطري، مواعيد، تواريخ
#
# Run:  python apl.py examples/2667-vaccine-reminder.apl

# التطعيم سنوي. بنطلّع اللي فاضله أقل من شهر.

import datetime

حيوانات = [("كلب", datetime.date(2026, 12, 25)), ("قطة", datetime.date(2027, 6, 1))]

اليوم = datetime.date(2026, 12, 11)
لكل ح في حيوانات:
    فرق = (ح[1] - اليوم).days
    لو فرق <= 30:
        اطبع("تذكير:", ح[0], "باقي", فرق, "يوم")
    وإلا:
        اطبع("لسه:", ح[0])

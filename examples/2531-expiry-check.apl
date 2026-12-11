# مثال 2531 — فحص الصلاحية
# Expiry check
# Demonstrates: تواريخ، شروط، فروق
#
# Run:  python apl.py examples/2531-expiry-check.apl

# المنتجات اللي قربت تنتهي بتتحط في قايمة تنبيه.

import datetime

اليوم = datetime.date(2026, 12, 11)
منتجات = [("لبن", datetime.date(2026, 12, 14)), ("جبن", datetime.date(2027, 3, 1)), ("عصير", datetime.date(2026, 12, 9))]

لكل م في منتجات:
    فرق = (م[1] - اليوم).days
    لو فرق < 0:
        اطبع(م[0], "منتهي")
    وإلا لو فرق <= 7:
        اطبع(م[0], "قرب ينتهي:", فرق, "يوم")

# مثال 2451 — أيام الشحن
# Shipping days
# Demonstrates: تواريخ، شروط، طرح
#
# Run:  python apl.py examples/2451-tracking-days.apl

# من يوم الشحن ليوم التسليم، والأيام الباقية.

import datetime

شحن = datetime.date(2026, 12, 8)
تسليم = datetime.date(2026, 12, 15)
اليوم = datetime.date(2026, 12, 11)

اطبع("المدة:", (تسليم - شحن).days, "يوم")
اطبع("الباقي:", (تسليم - اليوم).days, "يوم")
لو اليوم >= تسليم:
    اطبع("اتسلم")

# مثال 2846 — انتهاء عقد مورد
# Vendor contract expiry
# Demonstrates: مشتريات، عقود، مواعيد
#
# Run:  python apl.py examples/2846-vendor-expiry.apl

# العقود اللي بتنتهي في 60 يوم بتتحط في قايمة التجديد.

import datetime

عقود = [("مورد أ", datetime.date(2027, 1, 20)), ("مورد ب", datetime.date(2027, 8, 1))]

اليوم = datetime.date(2026, 12, 11)
لكل ع في عقود:
    فرق = (ع[1] - اليوم).days
    لو فرق <= 60:
        اطبع("جدد:", ع[0], "باقي", فرق, "يوم")
    وإلا:
        اطبع("سليم:", ع[0])

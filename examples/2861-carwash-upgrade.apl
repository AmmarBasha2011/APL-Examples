# مثال 2861 — ترقية الغسيل
# Upgrading a car wash
# Demonstrates: خدمات، تسعير، قرارات
#
# Run:  python apl.py examples/2861-carwash-upgrade.apl

# لو العميل طلب تلميع، الغسيل بيتحسب بسعر الباكدج الكامل مش منفصل.

دالة سعر(غسيل, تلميع):
    لو تلميع:
        ارجع 180
    ارجع 60

اطبع("غسيل:", سعر(True, False))
اطبع("غسيل وتلميع:", سعر(True, True))

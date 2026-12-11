# مثال 2829 — تجديد عقود العملاء
# Renewing customer contracts
# Demonstrates: مبيعات، عقود، مواعيد
#
# Run:  python apl.py examples/2829-contract-renewal-sales.apl

# التجديد بيتكلم مع العميل قبل الانتهاء بـ90 يوم.

import datetime

دالة حالة(انتهاء, اليوم):
    فرق = (انتهاء - اليوم).days
    لو فرق <= 90:
        ارجع "ابدأ التجديد: باقي " + str(فرق) + " يوم"
    ارجع "لسه بدري"

اطبع(حالة(datetime.date(2027, 2, 1), datetime.date(2026, 12, 11)))
اطبع(حالة(datetime.date(2027, 8, 1), datetime.date(2026, 12, 11)))

# مثال 2879 — خصم قرب الانتهاء
# Near-expiry discount
# Demonstrates: صيدلية، تواريخ، تسعير
#
# Run:  python apl.py examples/2879-near-expiry-discount.apl

# أقل من 3 شهور للانتهاء: خصم 30%، وأقل من شهر: 50%.

import datetime

دالة خصم(انتهاء, اليوم):
    فرق = (انتهاء - اليوم).days
    لو فرق <= 30:
        ارجع 50
    لو فرق <= 90:
        ارجع 30
    ارجع 0

اطبع("باقي 20 يوم:", خصم(datetime.date(2026, 12, 31), datetime.date(2026, 12, 11)), "%")
اطبع("باقي 60 يوم:", خصم(datetime.date(2027, 2, 10), datetime.date(2026, 12, 11)), "%")

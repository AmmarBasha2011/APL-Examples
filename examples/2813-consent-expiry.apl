# مثال 2813 — صلاحية الموافقة
# Consent expiry
# Demonstrates: بيانات، تواريخ، التزام
#
# Run:  python apl.py examples/2813-consent-expiry.apl

# موافقة العميل على التسويق صالحة سنتين، وبعدها لازم تجديد.

import datetime

دالة حالة(موافقة, اليوم):
    فرق = (اليوم - موافقة).days
    لو فرق >= 730:
        ارجع "لازم تجديد الموافقة"
    ارجع "سارية"

اطبع(حالة(datetime.date(2026, 1, 1), datetime.date(2026, 12, 11)))
اطبع(حالة(datetime.date(2024, 1, 1), datetime.date(2026, 12, 11)))

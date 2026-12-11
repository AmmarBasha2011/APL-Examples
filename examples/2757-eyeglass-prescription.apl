# مثال 2757 — صلاحية مقاس النظارة
# Eyeglass prescription validity
# Demonstrates: عيادة، تواريخ، تحقق
#
# Run:  python apl.py examples/2757-eyeglass-prescription.apl

# المقاس صالح سنة. بعدها لازم كشف جديد قبل ما يتعمل نظارة.

import datetime

دالة صالح(كشف, اليوم):
    فرق = (اليوم - كشف).days
    لو فرق <= 365:
        ارجع "صالح"
    ارجع "منتهي — لازم كشف جديد"

اطبع(صالح(datetime.date(2026, 6, 1), datetime.date(2026, 12, 11)))
اطبع(صالح(datetime.date(2025, 6, 1), datetime.date(2026, 12, 11)))

# مثال 2995 — صلاحية الترجمة المعتمدة
# A certified translation
# Demonstrates: ترجمة، تواريخ، تحقق
#
# Run:  python apl.py examples/2995-certified-translation.apl

# الترجمة المعتمدة صالحة 6 شهور من تاريخ الاعتماد للاستخدام الرسمي.

import datetime

دالة صالح(اعتماد, اليوم):
    فرق = (اليوم - اعتماد).days
    لو فرق <= 180:
        ارجع "صالحة"
    ارجع "محتاجة تحديث"

اطبع(صالح(datetime.date(2026, 9, 1), datetime.date(2026, 12, 11)))
اطبع(صالح(datetime.date(2026, 3, 1), datetime.date(2026, 12, 11)))

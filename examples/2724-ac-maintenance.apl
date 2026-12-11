# مثال 2724 — صيانة التكييف
# AC servicing before summer
# Demonstrates: صيانة، مواعيد، خدمات
#
# Run:  python apl.py examples/2724-ac-maintenance.apl

# كل وحدة محتاجة صيانة قبل مايو. بنطلّع الوحدات اللي مامرش عليها سنة.

import datetime

وحدات = [("غرفة النوم", datetime.date(2025, 9, 1)), ("الصالة", datetime.date(2026, 3, 1))]

اليوم = datetime.date(2026, 12, 11)
لكل و في وحدات:
    فرق = (اليوم - و[1]).days
    لو فرق > 365:
        اطبع("مستحقة:", و[0])
    وإلا:
        اطبع("سليمة:", و[0])

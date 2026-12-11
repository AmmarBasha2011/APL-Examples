# مثال 2683 — فجوات خطة المحتوى
# Gaps in a content calendar
# Demonstrates: محتوى، تواريخ، تخطيط
#
# Run:  python apl.py examples/2683-content-gap.apl

# الخطة محتاجة بوست كل 3 أيام. بنطلّع الفجوات.

import datetime

مواعيد = [datetime.date(2026, 12, 1), datetime.date(2026, 12, 4), datetime.date(2026, 12, 12)]

السابق = مواعيد[0]
لكل م في مواعيد[1:]:
    فرق = (م - السابق).days
    لو فرق > 3:
        اطبع("فجوة", فرق - 3, "يوم قبل", م.day)
    السابق = م

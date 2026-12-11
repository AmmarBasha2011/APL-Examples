# مثال 2633 — نهاية فترة الاختبار
# End of probation
# Demonstrates: تواريخ، موارد بشرية، قرارات
#
# Run:  python apl.py examples/2633-probation-end.apl

# فترة الاختبار 3 شهور، والمدير لازم يقرر قبل آخر 10 أيام.

import datetime

دالة حالة(بداية, اليوم, شهور):
    نهاية = datetime.date(بداية.year, بداية.month + شهور, بداية.day)
    فرق = (نهاية - اليوم).days
    لو فرق < 0:
        ارجع "الفترة خلصت — لازم قرار"
    لو فرق <= 10:
        ارجع "قرار مطلوب خلال " + str(فرق) + " يوم"
    ارجع "باقي " + str(فرق) + " يوم"

اطبع(حالة(datetime.date(2026, 9, 1), datetime.date(2026, 11, 25), 3))
اطبع(حالة(datetime.date(2026, 9, 1), datetime.date(2026, 10, 1), 3))

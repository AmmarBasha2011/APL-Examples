# مثال 2988 — فترة التبرع بالدم
# Blood donation interval
# Demonstrates: صحة، مواعيد، قواعد
#
# Run:  python apl.py examples/2988-donation-interval.apl

# الرجل 90 يوم والمرأة 120 يوم بين التبرعين.

import datetime

دالة مسموح(آخر, اليوم, أنثى):
    فرق = (اليوم - آخر).days
    حد = 90
    لو أنثى:
        حد = 120
    لو فرق >= حد:
        ارجع "مسموح"
    ارجع "باقي " + str(حد - فرق) + " يوم"

اطبع(مسموح(datetime.date(2026, 8, 1), datetime.date(2026, 12, 11), False))
اطبع(مسموح(datetime.date(2026, 8, 1), datetime.date(2026, 12, 11), True))

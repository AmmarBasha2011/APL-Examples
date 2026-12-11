# مثال 2602 — مدة الاسترجاع
# The return window
# Demonstrates: تواريخ، شروط، تجزئة
#
# Run:  python apl.py examples/2602-return-window.apl

# 14 يوم من الاستلام، ولو المنتج فيه عيب المدة مش بتتحسب.

import datetime

دالة مسموح(استلام, اليوم, عيب):
    لو عيب:
        ارجع "مسموح: عيب مصنع"
    فرق = (اليوم - استلام).days
    لو فرق <= 14:
        ارجع "مسموح: باقي " + str(14 - فرق) + " يوم"
    ارجع "مرفوض: عدت المدة"

اطبع(مسموح(datetime.date(2026, 12, 1), datetime.date(2026, 12, 11), False))
اطبع(مسموح(datetime.date(2026, 11, 1), datetime.date(2026, 12, 11), False))
اطبع(مسموح(datetime.date(2026, 11, 1), datetime.date(2026, 12, 11), True))

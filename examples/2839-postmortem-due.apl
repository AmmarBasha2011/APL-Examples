# مثال 2839 — موعد تقرير الحادث
# Postmortem due date
# Demonstrates: تشغيل، مواعيد، متابعة
#
# Run:  python apl.py examples/2839-postmortem-due.apl

# التقرير مطلوب في 5 أيام عمل من الحادث.

import datetime

دالة موعد(حادث, أيام):
    يوم = حادث
    عد = 0
    طالما عد < أيام:
        يوم = يوم + datetime.timedelta(days=1)
        لو يوم.weekday() != 4:
            عد = عد + 1
    ارجع يوم

دالة نص(تاريخ):
    ارجع str(تاريخ.day) + "/" + str(تاريخ.month)

اطبع("التقرير مستحق:", نص(موعد(datetime.date(2026, 12, 10), 5)))

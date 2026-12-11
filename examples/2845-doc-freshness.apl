# مثال 2845 — تحديث دليل التشغيل
# Keeping the runbook current
# Demonstrates: تشغيل، وثائق، جودة
#
# Run:  python apl.py examples/2845-doc-freshness.apl

# الدليل بيتحدث بعد كل تغيير في البنية، وبحد أقصى كل 6 شهور.

دالة حالة(آخر_تحديث, آخر_تغيير, اليوم):
    لو آخر_تحديث < آخر_تغيير:
        ارجع "الدليل أقدم من التغيير"
    لو (اليوم - آخر_تحديث).days > 180:
        ارجع "عدّى 6 شهور"
    ارجع "محدث"

import datetime

اطبع(حالة(datetime.date(2026, 11, 1), datetime.date(2026, 10, 1), datetime.date(2026, 12, 11)))
اطبع(حالة(datetime.date(2026, 5, 1), datetime.date(2026, 4, 1), datetime.date(2026, 12, 11)))

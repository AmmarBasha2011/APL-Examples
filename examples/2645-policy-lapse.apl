# مثال 2645 — سقوط الوثيقة
# A policy lapse
# Demonstrates: تأمين، مواعيد، شروط
#
# Run:  python apl.py examples/2645-policy-lapse.apl

# الوثيقة ليها 30 يوم سماح بعد تاريخ القسط، وبعدها بتتوقف.

import datetime

دالة حالة(قسط, اليوم):
    فرق = (اليوم - قسط).days
    لو فرق <= 0:
        ارجع "سارية"
    لو فرق <= 30:
        ارجع "سماح: باقي " + str(30 - فرق) + " يوم"
    ارجع "موقوفة"

اطبع(حالة(datetime.date(2026, 12, 1), datetime.date(2026, 12, 11)))
اطبع(حالة(datetime.date(2026, 11, 20), datetime.date(2026, 12, 11)))
اطبع(حالة(datetime.date(2026, 10, 1), datetime.date(2026, 12, 11)))

# مثال 2762 — تجديد رخصة العربية
# Vehicle registration renewal
# Demonstrates: مركبات، تواريخ، شروط
#
# Run:  python apl.py examples/2762-vehicle-registration.apl

# التجديد محتاج فحص فني سليم وتأمين ساري.

import datetime

دالة مسموح(فحص_سليم, تأمين_حتى, اليوم):
    لو فحص_سليم == False:
        ارجع "محتاج فحص فني"
    لو تأمين_حتى < اليوم:
        ارجع "التأمين منتهي"
    ارجع "التجديد مسموح"

اطبع(مسموح(True, datetime.date(2027, 3, 1), datetime.date(2026, 12, 11)))
اطبع(مسموح(False, datetime.date(2027, 3, 1), datetime.date(2026, 12, 11)))
اطبع(مسموح(True, datetime.date(2026, 10, 1), datetime.date(2026, 12, 11)))

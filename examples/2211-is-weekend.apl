# مثال 2211 — هل اليوم في الأجازة؟
# Is the date a weekend?
# Demonstrates: تواريخ، weekday، مجموعات
#
# Run:  python apl.py examples/2211-is-weekend.apl

# في مصر الأجازة الجمعة والسبت، مش السبت والأحد.
# فبنحدد أيام الأجازة كأرقام.

import datetime

أجازة = {4, 5}

دالة أجازة_سؤال(تاريخ):
    لو تاريخ.weekday() in أجازة:
        ارجع "أجازة"
    ارجع "شغل"

لكل ي في [datetime.date(2026, 12, 11), datetime.date(2026, 12, 12), datetime.date(2026, 12, 13)]:
    اطبع(ي, ي.strftime("%A"), "→", أجازة_سؤال(ي))

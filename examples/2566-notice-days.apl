# مثال 2566 — حساب مدة الإخطار
# Counting notice days
# Demonstrates: تواريخ، أيام، قانون
#
# Run:  python apl.py examples/2566-notice-days.apl

# مدة الإخطار بتتحسب بأيام العمل: الجمعة مش بتتحسب.
# التاريخ النهائي بيتأجل لو وقع على جمعة.

import datetime

دالة عمل(بداية, أيام):
    يوم = بداية
    عد = 0
    طالما عد < أيام:
        يوم = يوم + datetime.timedelta(days=1)
        لو يوم.weekday() != 4:
            عد = عد + 1
    ارجع يوم

دالة نص(تاريخ):
    ارجع str(تاريخ.day) + "/" + str(تاريخ.month) + "/" + str(تاريخ.year)

اطبع("إخطار 10 أيام عمل من", نص(datetime.date(2026, 12, 11)), "ينتهي", نص(عمل(datetime.date(2026, 12, 11), 10)))

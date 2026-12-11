# مثال 2855 — حذف البيانات القديمة
# Purging old data
# Demonstrates: بيانات، مدد، تحقق
#
# Run:  python apl.py examples/2855-retention-purge.apl

# السجلات الأقدم من 90 يوم بتتحذف، واللي فيها شكوى بتتحفظ.

import datetime

سجلات = [("سجل 1", datetime.date(2026, 9, 1), False), ("سجل 2", datetime.date(2026, 9, 1), True)]

اليوم = datetime.date(2026, 12, 11)
لكل س في سجلات:
    فرق = (اليوم - س[1]).days
    لو فرق > 90 و س[2] == False:
        اطبع("احذف:", س[0])
    وإلا:
        اطبع("احفظ:", س[0])

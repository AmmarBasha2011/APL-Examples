# مثال 2962 — فترة المسؤولية عن العيوب
# The defects liability period
# Demonstrates: مقاولات، عيوب، مواعيد
#
# Run:  python apl.py examples/2962-defect-liability.apl

# المسؤولية 12 شهر من التسليم، والمقاول ملزم بإصلاح أي عيب فيها.

import datetime

دالة مسؤول(تسليم, اليوم, فيه_عيب):
    نهاية = datetime.date(تسليم.year + 1, تسليم.month, تسليم.day)
    لو اليوم > نهاية:
        ارجع "انتهت المسؤولية"
    لو فيه_عيب:
        ارجع "المقاول ملزم بالإصلاح"
    ارجع "تحت المسؤولية"

اطبع(مسؤول(datetime.date(2026, 3, 1), datetime.date(2026, 12, 11), True))
اطبع(مسؤول(datetime.date(2024, 3, 1), datetime.date(2026, 12, 11), True))

# مثال 2936 — نافذة الاستلام
# The pickup window
# Demonstrates: متاجر، مواعيد، شروط
#
# Run:  python apl.py examples/2936-pickup-window.apl

# الطلب بيتحفظ 48 ساعة، وبعدها بيرجع للمخزون.

import datetime

دالة حالة(جاهز, اليوم):
    فرق = (اليوم - جاهز).days
    لو فرق > 2:
        ارجع "رجع للمخزون"
    ارجع "مستني: باقي " + str(2 - فرق) + " يوم"

اطبع(حالة(datetime.date(2026, 12, 11), datetime.date(2026, 12, 11)))
اطبع(حالة(datetime.date(2026, 12, 1), datetime.date(2026, 12, 11)))

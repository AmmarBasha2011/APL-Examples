# مثال 2959 — دفعة الضمان
# The retention release
# Demonstrates: عقود، دفعات، شروط
#
# Run:  python apl.py examples/2959-retention-payment.apl

# المحتجز بيرجع بعد 12 شهر من التسليم النهائي، لو مفيش ملاحظات.

import datetime

دالة حالة(تسليم, اليوم, ملاحظات):
    نهاية = datetime.date(تسليم.year + 1, تسليم.month, تسليم.day)
    لو اليوم < نهاية:
        ارجع "لسه محتجز"
    لو ملاحظات:
        ارجع "محتجز: فيه ملاحظات"
    ارجع "يترجع"

اطبع(حالة(datetime.date(2025, 6, 1), datetime.date(2026, 12, 11), False))
اطبع(حالة(datetime.date(2025, 6, 1), datetime.date(2026, 12, 11), True))

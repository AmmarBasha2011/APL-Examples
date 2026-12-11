# مثال 2546 — صلاحية الجواز للسفر
# Passport validity for travel
# Demonstrates: تواريخ، شروط، سفر
#
# Run:  python apl.py examples/2546-passport-validity.apl

# كتير من الدول بتطلب صلاحية 6 شهور بعد تاريخ السفر.
# قبل الحجز بنفحص الجواز على القاعدة دي.

import datetime

دالة كفاية(انتهاء, سفر, شهور):
    حد = سفر + datetime.timedelta(days=30 * شهور)
    لو انتهاء >= حد:
        ارجع "الجواز كفاية"
    ارجع "الجواز ماينفعش للسفر"

اطبع(كفاية(datetime.date(2029, 5, 1), datetime.date(2026, 12, 20), 6))
اطبع(كفاية(datetime.date(2027, 3, 1), datetime.date(2026, 12, 20), 6))

# مثال 2197 — ترتيب بدون حساسية لحالة الحرف
# Sorting without case sensitivity
# Demonstrates: ترتيب، casefold، نصوص
#
# Run:  python apl.py examples/2197-sort-casefold.apl

# الترتيب العادي بيحط الحروف الكبيرة قبل الصغيرة،
# فبنرتب بمفتاح صغير.

أسماء = ["Sara", "ali", "Omar", "basma", "Ziad"]

اطبع(sorted(أسماء))
اطبع(sorted(أسماء, key=(س) => س.lower()))
اطبع(sorted(أسماء, key=(س) => س.casefold()))

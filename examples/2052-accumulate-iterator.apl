# مثال 2052 — مجاميع تراكمية
# Running totals
# Demonstrates: accumulate، مجموع تراكمي، أكبر حتى الآن
#
# Run:  python apl.py examples/2052-accumulate-iterator.apl

# accumulate بتدي المجموع التراكمي بعد كل عنصر.
# لو مرّرت دالة، بتستخدمها بدل الجمع.

من itertools استورد accumulate

مبالغ = [100, -30, 50, -200, 80]
اطبع(list(accumulate(مبالغ)))
اطبع(list(accumulate([1, 2, 3, 4], (أ, ب) => أ * ب)))

# أعلى رصيد وصل له الحساب
اطبع(max(accumulate(مبالغ)))

# أقل رصيد (أكبر سحب)
اطبع(min(accumulate([100, -30, -200, 10])))

# نفس المجموع التراكمي بحلقة عادية، للمقارنة
تراكمي = []
مجموع = 0
لكل م في مبالغ:
    مجموع += م
    تراكمي.append(مجموع)
اطبع(تراكمي)

# أكبر حتى الآن
اطبع(list(accumulate([3, 1, 4, 1, 5], max)))

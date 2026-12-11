
# apl-source:1
# مثال 2052 — مجاميع تراكمية
# apl-source:2
# Running totals
# apl-source:3
# Demonstrates: accumulate، مجموع تراكمي، أكبر حتى الآن
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2052-accumulate-iterator.apl
# apl-source:6

# apl-source:7
# accumulate بتدي المجموع التراكمي بعد كل عنصر.
# apl-source:8
# لو مرّرت دالة، بتستخدمها بدل الجمع.
# apl-source:9

# apl-source:10
from itertools import accumulate
# apl-source:11

# apl-source:12
مبالغ = [100, -30, 50, -200, 80]
# apl-source:13
print(list(accumulate(مبالغ)))
# apl-source:14
print(list(accumulate([1, 2, 3, 4], lambda أ, ب: أ * ب)))
# apl-source:15

# apl-source:16
# أعلى رصيد وصل له الحساب
# apl-source:17
print(max(accumulate(مبالغ)))
# apl-source:18

# apl-source:19
# أقل رصيد (أكبر سحب)
# apl-source:20
print(min(accumulate([100, -30, -200, 10])))
# apl-source:21

# apl-source:22
# نفس المجموع التراكمي بحلقة عادية، للمقارنة
# apl-source:23
تراكمي = []
# apl-source:24
مجموع = 0
# apl-source:25
for م in مبالغ:
    # apl-source:26
    مجموع += م
    # apl-source:27
    تراكمي.append(مجموع)
# apl-source:28
print(تراكمي)
# apl-source:29

# apl-source:30
# أكبر حتى الآن
# apl-source:31
print(list(accumulate([3, 1, 4, 1, 5], max)))
# apl-source:32

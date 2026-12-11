
# apl-source:1
# مثال 2053 — كل الأزواج من قائمتين
# apl-source:2
# Every pair from two lists
# apl-source:3
# Demonstrates: product، جداء ديكارتي، تداخل
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2053-product-pairs.apl
# apl-source:6

# apl-source:7
# product بتولّد كل التوليفات: كل عنصر من الأولى مع كل عنصر من التانية.
# apl-source:8
# نفس النتيجة بحلقتين متداخلتين.
# apl-source:9

# apl-source:10
from itertools import product
# apl-source:11

# apl-source:12
مقاسات = ["S", "M"]
# apl-source:13
ألوان = ["أحمر", "أزرق", "أخضر"]
# apl-source:14
print(list(product(مقاسات, ألوان)))
# apl-source:15

# apl-source:16
# العدد = حاصل ضرب الأطوال
# apl-source:17
print(len(list(product(مقاسات, ألوان))), len(مقاسات) * len(ألوان))
# apl-source:18

# apl-source:19
# نفس الحاجة بحلقتين
# apl-source:20
أزواج = []
# apl-source:21
for م in مقاسات:
    # apl-source:22
    for ل in ألوان:
        # apl-source:23
        أزواج.append((م, ل))
# apl-source:24
print(أزواج)
# apl-source:25

# apl-source:26
# product بتاخد repeat للتكرار من نفس القائمة
# apl-source:27
print(list(product("01", repeat=2)))
# apl-source:28
print(len(list(product([1, 2, 3], repeat=3))))
# apl-source:29

# apl-source:30
# رمز من 3 أرقام من غير تكرار
# apl-source:31
print(len(list(product("0123456789", repeat=3))))
# apl-source:32

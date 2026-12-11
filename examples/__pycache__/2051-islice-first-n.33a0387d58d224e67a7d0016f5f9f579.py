
# apl-source:1
# مثال 2051 — أول ن عناصر من تسلسل
# apl-source:2
# Take the first n items
# apl-source:3
# Demonstrates: islice، تقطيع بلا نسخ، خطوة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2051-islice-first-n.apl
# apl-source:6

# apl-source:7
# islice بتاخد من أي تسلسل من غير ما تنسخه كله.
# apl-source:8
# الفرق عن التقطيع إنها بتشتغل على أي مولد كمان.
# apl-source:9

# apl-source:10
from itertools import islice
# apl-source:11

# apl-source:12
print(list(islice(range(100), 5)))
# apl-source:13
print(list(islice(range(100), 10, 15)))
# apl-source:14
print(list(islice(range(100), 0, 20, 5)))
# apl-source:15

# apl-source:16
# من نص
# apl-source:17
print("".join(islice("abcdefgh", 3)))
# apl-source:18

# apl-source:19
# من مولد لا نهائي: أول 4 أرقام زوجية
# apl-source:20
def زوجي():
    # apl-source:21
    ن = 0
    # apl-source:22
    while True:
        # apl-source:23
        yield ن
        # apl-source:24
        ن += 2
# apl-source:25

# apl-source:26
print(list(islice(زوجي(), 4)))
# apl-source:27

# apl-source:28
# التقطيع المباشر على قائمة
# apl-source:29
قائمة = list(range(100))
# apl-source:30
print(قائمة[:5] == list(islice(range(100), 5)))
# apl-source:31

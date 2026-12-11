
# apl-source:1
# مثال 2072 — نقل مصفوفة بـ zip
# apl-source:2
# Transpose a matrix with zip
# apl-source:3
# Demonstrates: zip، تفكيك، صفوف وأعمدة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2072-zip-transpose.apl
# apl-source:6

# apl-source:7
# zip بتجمع العنصر الأول من كل تسلسل مع بعض، وبعده التاني، وهكذا.
# apl-source:8
# على مصفوفة، ده بيقلب الصفوف أعمدة.
# apl-source:9

# apl-source:10
مصفوفة = [
    # apl-source:11
    [1, 2, 3],
    # apl-source:12
    [4, 5, 6],
# apl-source:13
]
# apl-source:14

# apl-source:15
منقولة = [list(عمود) for عمود in zip(*مصفوفة)]
# apl-source:16
print(منقولة)
# apl-source:17

# apl-source:18
# الأعمدة من غير تحويل لقوايم
# apl-source:19
print(list(zip(*مصفوفة)))
# apl-source:20

# apl-source:21
# مجموع كل عمود
# apl-source:22
print([sum(عمود) for عمود in zip(*مصفوفة)])
# apl-source:23
print([sum(صف) for صف in مصفوفة])
# apl-source:24

# apl-source:25
# zip بتوقف عند أقصر تسلسل
# apl-source:26
print(list(zip([1, 2, 3], "أب")))
# apl-source:27

# apl-source:28
# أزواج من قيمتين
# apl-source:29
أسماء = ["سارة", "علي"]
# apl-source:30
أعمار = [30, 25]
# apl-source:31
print(dict(zip(أسماء, أعمار)))
# apl-source:32

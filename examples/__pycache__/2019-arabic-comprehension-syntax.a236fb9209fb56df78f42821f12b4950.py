
# apl-source:1
# مثال 2019 — استيعاب قائمة بشرط عربي
# apl-source:2
# List comprehension with a filter
# apl-source:3
# Demonstrates: استيعاب، لكل، لو، تداخل
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2019-arabic-comprehension-syntax.apl
# apl-source:6

# apl-source:7
# الشكل العربي: [التعبير لكل عنصر في المصدر لو الشرط]
# apl-source:8
# وبيدخل جوه بعضه، زي الاستيعاب البايثوني بالظبط.
# apl-source:9

# apl-source:10
أرقام = [1, 2, 3, 4, 5, 6]
# apl-source:11
print([ن * ن for ن in أرقام if ن % 2 == 0])
# apl-source:12
print([ن for ن in أرقام if ن > 3])
# apl-source:13

# apl-source:14
# مصدرين في نفس السطر
# apl-source:15
print([(x, y) for x in [1, 2] for y in ["س", "ص"]])
# apl-source:16

# apl-source:17
# استيعاب جوه استيعاب: جدول ضرب صغير
# apl-source:18
جدول = []
# apl-source:19
for أ in range(1, 4):
    # apl-source:20
    جدول.append([ب * أ for ب in range(1, 4)])
# apl-source:21
print(جدول)
# apl-source:22

# apl-source:23
# نفس الحاجة بالشكل البايثوني، للمقارنة
# apl-source:24
print([x * x for x in أرقام if x % 2 == 0])
# apl-source:25

# apl-source:26
# الشرط على النص
# apl-source:27
كلمات = ["مدارس", "كتاب", "بيوت", "قلم"]
# apl-source:28
print([ك for ك in كلمات if ك.endswith("س")])
# apl-source:29

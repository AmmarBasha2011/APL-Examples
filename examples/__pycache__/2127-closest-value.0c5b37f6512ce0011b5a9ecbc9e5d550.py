
# apl-source:1
# مثال 2127 — أقرب قيمة لرقم
# apl-source:2
# The closest value to a number
# apl-source:3
# Demonstrates: min بمفتاح، فرق، ترتيب
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2127-closest-value.apl
# apl-source:6

# apl-source:7
# أقرب قيمة هي اللي الفرق بينها وبين الهدف أصغر.
# apl-source:8
# min بمفتاح المسافة بتحل المسألة من غير ترتيب.
# apl-source:9

# apl-source:10
def أقرب(قائمة, هدف):
    # apl-source:11
    return min(قائمة, key=lambda ق: abs(ق - هدف))
# apl-source:12

# apl-source:13
درجات = [55, 62, 70, 78, 90]
# apl-source:14
for هدف in [60, 75, 100]:
    # apl-source:15
    print(هدف, "->", أقرب(درجات, هدف))
# apl-source:16

# apl-source:17
# مع التعادل، min بترجع أول واحدة
# apl-source:18
print(أقرب([10, 20], 15))
# apl-source:19

# apl-source:20
# أقرب قيمة أعلى بس
# apl-source:21
def أقرب_أعلى(قائمة, هدف):
    # apl-source:22
    أعلى = [ق for ق in قائمة if ق >= هدف]
    # apl-source:23
    return min(أعلى) if len(أعلى) > 0 else None
# apl-source:24

# apl-source:25
print(أقرب_أعلى(درجات, 71), أقرب_أعلى(درجات, 200))
# apl-source:26

# apl-source:27
# أقرب عنصر لمجموعة قيم
# apl-source:28
print([أقرب(درجات, ن) for ن in [56, 88]])
# apl-source:29

# apl-source:30
# الفرق نفسه
# apl-source:31
print(abs(أقرب(درجات, 75) - 75))
# apl-source:32

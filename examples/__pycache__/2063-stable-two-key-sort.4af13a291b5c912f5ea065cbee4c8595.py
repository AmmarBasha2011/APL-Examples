
# apl-source:1
# مثال 2063 — ترتيب على مرحلتين
# apl-source:2
# Two-stage sorting
# apl-source:3
# Demonstrates: ترتيب مستقر، مفتاحين، أولوية
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2063-stable-two-key-sort.apl
# apl-source:6

# apl-source:7
# الترتيب في بايثون مستقر: العناصر المتساوية بتحافظ على ترتيبها.
# apl-source:8
# فلو رتبت مرتين، الترتيب التاني هو الأساسي والأول بيبقى فاصل التعادل.
# apl-source:9

# apl-source:10
لاعبون = [("سارة", 90), ("علي", 90), ("بدر", 80), ("منى", 80)]
# apl-source:11

# apl-source:12
# الأول بالاسم، وبعدين بالنقاط: النقاط أساسية والاسم فاصل
# apl-source:13
بالاسم = sorted(لاعبون, key=lambda ل: ل[0])
# apl-source:14
النتيجة = sorted(بالاسم, key=lambda ل: -ل[1])
# apl-source:15
print(النتيجة)
# apl-source:16

# apl-source:17
# نفس الحاجة بمفتاح واحد مركّب
# apl-source:18
print(sorted(لاعبون, key=lambda ل: (-ل[1], ل[0])))
# apl-source:19

# apl-source:20
# الترتيب العادي بيفضل ترتيب الإدخال عند التعادل
# apl-source:21
print(sorted([("أ", 1), ("ب", 1), ("ج", 1)], key=lambda س: س[1]))
# apl-source:22

# apl-source:23
# ترتيب تنازلي للنقاط وتصاعدي للاسم في سطر واحد
# apl-source:24
print(sorted(لاعبون, key=lambda ل: (ل[1], ل[0]), reverse=True))
# apl-source:25

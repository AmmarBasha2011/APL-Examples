
# apl-source:1
# مثال 2088 — ترتيب كائنات بمقارنة
# apl-source:2
# Sort objects with a comparison
# apl-source:3
# Demonstrates: __lt__، sorted، مقارنة مخصصة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2088-object-comparison-sort.apl
# apl-source:6

# apl-source:7
# sorted بتحتاج __lt__ بس. من غيرها، مقارنة الكائنات بترفع TypeError.
# apl-source:8
# والمقارنة بتخليك تحدد الترتيب اللي انت عايزه، مش الترتيب الأبجدي.
# apl-source:9

# apl-source:10
class لاعب:
    # apl-source:11
    def __init__(ذات, اسم, نقاط):
        # apl-source:12
        ذات.اسم = اسم
        # apl-source:13
        ذات.نقاط = نقاط
# apl-source:14

    # apl-source:15
    def __lt__(ذات, تاني):
        # apl-source:16
        return ذات.نقاط < تاني.نقاط
# apl-source:17

    # apl-source:18
    def __repr__(ذات):
        # apl-source:19
        return ذات.اسم + "(" + str(ذات.نقاط) + ")"
# apl-source:20

# apl-source:21
فريق = [لاعب("سارة", 12), لاعب("علي", 30), لاعب("بدر", 7)]
# apl-source:22
print(sorted(فريق))
# apl-source:23
print(max(فريق), min(فريق))
# apl-source:24

# apl-source:25
# المقارنة بالأكبر أولاً من غير عكس الدالة
# apl-source:26
print(sorted(فريق, reverse=True))
# apl-source:27

# apl-source:28
# لو مش عايز تلمس الصنف، استخدم مفتاح ترتيب
# apl-source:29
print(sorted(فريق, key=lambda ل: ل.اسم))
# apl-source:30

# apl-source:31
# من غير __lt__ المقارنة بتفشل
# apl-source:32
class بلا_مقارنة:
    # apl-source:33
    def __init__(ذات, قيمة):
        # apl-source:34
        ذات.قيمة = قيمة
# apl-source:35

# apl-source:36
try:
    # apl-source:37
    sorted([بلا_مقارنة(1), بلا_مقارنة(2)])
# apl-source:38
except TypeError:
    # apl-source:39
    print("مفيش مقارنة بين الكائنين")
# apl-source:40

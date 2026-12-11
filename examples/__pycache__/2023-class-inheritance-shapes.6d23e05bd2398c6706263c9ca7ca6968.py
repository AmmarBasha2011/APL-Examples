
# apl-source:1
# مثال 2023 — وراثة الأشكال
# apl-source:2
# Inheritance of shapes
# apl-source:3
# Demonstrates: وراثة، إعادة تعريف، صنف أب
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2023-class-inheritance-shapes.apl
# apl-source:6

# apl-source:7
# الصنف الابن بيورث الدوال، ويقدر يعيد تعريف اللي عايزه.
# apl-source:8
# الصنف الأب بيعرّف الشكل العام، وكل ابن بيحسب بطريقته.
# apl-source:9

# apl-source:10
class شكل:
    # apl-source:11
    def __init__(ذات, اسم):
        # apl-source:12
        ذات.اسم = اسم
# apl-source:13

    # apl-source:14
    def مساحة(ذات):
        # apl-source:15
        raise NotImplementedError("كل شكل يحسبها")
# apl-source:16

    # apl-source:17
    def وصف(ذات):
        # apl-source:18
        return ذات.اسم + ": " + str(ذات.مساحة())
# apl-source:19

# apl-source:20
class مستطيل(شكل):
    # apl-source:21
    def __init__(ذات, عرض, ارتفاع):
        # apl-source:22
        شكل.__init__(ذات, "مستطيل")
        # apl-source:23
        ذات.عرض = عرض
        # apl-source:24
        ذات.ارتفاع = ارتفاع
# apl-source:25

    # apl-source:26
    def مساحة(ذات):
        # apl-source:27
        return ذات.عرض * ذات.ارتفاع
# apl-source:28

# apl-source:29
class مثلث(شكل):
    # apl-source:30
    def __init__(ذات, قاعدة, ارتفاع):
        # apl-source:31
        شكل.__init__(ذات, "مثلث")
        # apl-source:32
        ذات.قاعدة = قاعدة
        # apl-source:33
        ذات.ارتفاع = ارتفاع
# apl-source:34

    # apl-source:35
    def مساحة(ذات):
        # apl-source:36
        return ذات.قاعدة * ذات.ارتفاع / 2
# apl-source:37

# apl-source:38
for ش in [مستطيل(3, 4), مثلث(6, 2)]:
    # apl-source:39
    print(ش.وصف())
# apl-source:40

# apl-source:41
print(isinstance(مستطيل(1, 1), شكل))
# apl-source:42

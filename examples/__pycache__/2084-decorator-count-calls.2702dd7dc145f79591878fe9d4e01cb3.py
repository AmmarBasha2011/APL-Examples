
# apl-source:1
# مثال 2084 — ديكوريتور بيعد النداءات
# apl-source:2
# A decorator that counts calls
# apl-source:3
# Demonstrates: ديكوريتور، دالة بترجع دالة، عدّ
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2084-decorator-count-calls.apl
# apl-source:6

# apl-source:7
# الديكوريتور دالة بتاخد دالة وبترجع دالة تانية.
# apl-source:8
# هنا الغلاف بيزود عدّاد قبل ما ينادي الأصل.
# apl-source:9

# apl-source:10
def عد_النداءات(دالة_):
    # apl-source:11
    عد = [0]
# apl-source:12

    # apl-source:13
    def غلاف(*وسائط, **خيارات):
        # apl-source:14
        عد[0] += 1
        # apl-source:15
        return دالة_(*وسائط, **خيارات)
# apl-source:16

    # apl-source:17
    غلاف.العدد = عد
    # apl-source:18
    return غلاف
# apl-source:19

# apl-source:20
@عد_النداءات
# apl-source:21
def مربع(ن):
    # apl-source:22
    return ن * ن
# apl-source:23

# apl-source:24
print(مربع(3), مربع(4), مربع(5))
# apl-source:25
print(مربع.العدد[0])
# apl-source:26

# apl-source:27
# الديكوريتور نفسه من غير @
# apl-source:28
def تحية(اسم):
    # apl-source:29
    return "أهلاً " + اسم
# apl-source:30

# apl-source:31
محسّنة = عد_النداءات(تحية)
# apl-source:32
print(محسّنة("سارة"), محسّنة("علي"))
# apl-source:33
print(محسّنة.العدد[0])
# apl-source:34

# apl-source:35
# الدالة الأصلية لسه موجودة ومحتفظة باسمها
# apl-source:36
print(تحية("بدر"))
# apl-source:37

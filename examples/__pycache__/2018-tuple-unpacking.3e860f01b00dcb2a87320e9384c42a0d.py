
# apl-source:1
# مثال 2018 — تفكيك المجموعة
# apl-source:2
# Tuple unpacking
# apl-source:3
# Demonstrates: مجموعة، تفكيك، تبديل، نجمة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2018-tuple-unpacking.apl
# apl-source:6

# apl-source:7
# مجموعة هي tuple: ثابتة، وبتتفكك على متغيرات في سطر واحد.
# apl-source:8
# التفكيك بيشتغل مع أي تسلسل: مجموعة، قائمة، نص.
# apl-source:9

# apl-source:10
زوج = (3, 7)
# apl-source:11
س, ص = زوج
# apl-source:12
print(س, ص)
# apl-source:13

# apl-source:14
# تبديل من غير متغير مؤقت
# apl-source:15
س, ص = ص, س
# apl-source:16
print(س, ص)
# apl-source:17

# apl-source:18
# نجمة بتلم الباقي في قائمة
# apl-source:19
أول, *الباقي = [1, 2, 3, 4]
# apl-source:20
print(أول, الباقي)
# apl-source:21

# apl-source:22
*الأوائل, آخر = "APL"
# apl-source:23
print(الأوائل, آخر)
# apl-source:24

# apl-source:25
# تفكيك جوه لكل
# apl-source:26
for اسم, عمر in [("سارة", 30), ("علي", 25)]:
    # apl-source:27
    print(اسم, عمر)
# apl-source:28

# apl-source:29
# الرجوع بمجموعة من دالة
# apl-source:30
def قسمة_وباقي(أ, ب):
    # apl-source:31
    return (أ // ب, أ % ب)
# apl-source:32

# apl-source:33
خارج, باقي = قسمة_وباقي(17, 5)
# apl-source:34
print(خارج, باقي)
# apl-source:35


# apl-source:1
# مثال 2038 — قسمة أرضية بالسالب
# apl-source:2
# Floor division with negative numbers
# apl-source:3
# Demonstrates: //، %، إشارة السالب
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2038-floor-division-negatives.apl
# apl-source:6

# apl-source:7
# // بتقرّب للأسفل (ناحية السالب اللانهائي) مش ناحية الصفر.
# apl-source:8
# و% بتاخد إشارة المقسوم عليه. الاتنين بيفضلوا متسقين مع بعض.
# apl-source:9

# apl-source:10
print(3, 1)
# apl-source:11
print(-7 // 2, -7 % 2)
# apl-source:12
print(7 // -2, 7 % -2)
# apl-source:13
print(-7 // -2, -7 % -2)
# apl-source:14

# apl-source:15
# القاعدة: أ == (أ // ب) * ب + (أ % ب) دايماً
# apl-source:16
for أ in [7, -7, 13]:
    # apl-source:17
    for ب in [2, -3]:
        # apl-source:18
        print(أ, ب, أ == (أ // ب) * ب + (أ % ب))
# apl-source:19

# apl-source:20
# لو عايز الباقي دايماً موجب، زوّده بالمقسوم عليه
# apl-source:21
def باقي_موجب(أ, ب):
    # apl-source:22
    return أ % ب if ب > 0 else -((-أ) % ب)
# apl-source:23

# apl-source:24
print(باقي_موجب(-7, 3), باقي_موجب(7, 3))
# apl-source:25

# apl-source:26
# القسمة العادية / بترجع عشري دايماً
# apl-source:27
print(3.5, -7 / 2)
# apl-source:28

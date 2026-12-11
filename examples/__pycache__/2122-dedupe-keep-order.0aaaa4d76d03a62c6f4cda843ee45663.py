
# apl-source:1
# مثال 2122 — حذف المكرر مع الحفاظ على الترتيب
# apl-source:2
# Remove duplicates keeping the order
# apl-source:3
# Demonstrates: مجموعة مساعدة، حلقة، ترتيب
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2122-dedupe-keep-order.apl
# apl-source:6

# apl-source:7
# مجموعة() وحدها بتشيل التكرار بس مش بتحافظ على الترتيب.
# apl-source:8
# بنستخدم مجموعة للفحص وقائمة للنتيجة، فالاتنين بيحصلوا.
# apl-source:9

# apl-source:10
def فريد(ق):
    # apl-source:11
    شوهد = set()
    # apl-source:12
    نتيجة = []
    # apl-source:13
    for ع in ق:
        # apl-source:14
        if ع not in شوهد:
            # apl-source:15
            شوهد.add(ع)
            # apl-source:16
            نتيجة.append(ع)
    # apl-source:17
    return نتيجة
# apl-source:18

# apl-source:19
أرقام = [3, 1, 3, 2, 1, 4, 2]
# apl-source:20
print(فريد(أرقام))
# apl-source:21
print(sorted(set(أرقام)))
# apl-source:22

# apl-source:23
# على نصوص، الحروف بتتكرر بنفس الطريقة
# apl-source:24
print("".join(فريد("مدرسة مدرسة")))
# apl-source:25

# apl-source:26
# من غير مجموعة: قائمة الفحص نفسها
# apl-source:27
def فريد_بلا_مجموعة(ق):
    # apl-source:28
    نتيجة = []
    # apl-source:29
    for ع in ق:
        # apl-source:30
        if ع not in نتيجة:
            # apl-source:31
            نتيجة.append(ع)
    # apl-source:32
    return نتيجة
# apl-source:33

# apl-source:34
print(فريد_بلا_مجموعة(أرقام))
# apl-source:35

# apl-source:36
# إزالة المتكرر المتتالي بس
# apl-source:37
print([ع for i, ع in enumerate(أرقام) if i == 0 or ع != أرقام[i - 1]])
# apl-source:38


# apl-source:1
# مثال 2010 — عدد ومعدود بالعربي
# apl-source:2
# Arabic counted nouns
# apl-source:3
# Demonstrates: عدد_ومعدود، مفرد ومثنى وجمع، مؤنث
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2010-counted-noun-arabic.apl
# apl-source:6

# apl-source:7
# العربي بيغيّر شكل الكلمة مع العدد: كتاب واحد، كتابين، 3 كتب، 11 كتابًا.
# apl-source:8
# عدد_ومعدود بتعمل الشغل ده بدل ما تكتب الحالات بإيدك.
# apl-source:9

# apl-source:10
print(عدد_ومعدود(1, "كتاب"))
# apl-source:11
print(عدد_ومعدود(2, "كتاب"))
# apl-source:12
print(عدد_ومعدود(3, "كتاب"))
# apl-source:13
print(عدد_ومعدود(11, "كتاب"))
# apl-source:14
print(عدد_ومعدود(100, "كتاب"))
# apl-source:15

# apl-source:16
# المؤنث بياخد صيغة تانية
# apl-source:17
print(عدد_ومعدود(1, "مكتبة", مؤنث=True))
# apl-source:18
print(عدد_ومعدود(2, "مكتبة", مؤنث=True))
# apl-source:19

# apl-source:20
# ولو الكلمة جمعها شاذ، بتمرّره انت كوسيط تالت
# apl-source:21
print(عدد_ومعدود(3, "كتاب", "أسفار"))
# apl-source:22

# apl-source:23
# تقدر تستخدمها جوه سطر تقرير كامل
# apl-source:24
for ن in [1, 2, 5, 12]:
    # apl-source:25
    print("عندك", عدد_ومعدود(ن, "رسالة"), "جديدة")
# apl-source:26

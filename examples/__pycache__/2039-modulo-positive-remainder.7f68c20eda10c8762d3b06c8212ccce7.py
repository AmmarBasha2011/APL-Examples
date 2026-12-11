
# apl-source:1
# مثال 2039 — باقي إقليدي موجب
# apl-source:2
# A positive Euclidean remainder
# apl-source:3
# Demonstrates: %، إزاحة، دورية، فهرسة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2039-modulo-positive-remainder.apl
# apl-source:6

# apl-source:7
# الباقي الموجب بيخلي الفهرس يلف حولين الطول من غير ما يخرج برة.
# apl-source:8
# ده اللي بيخلي الدوران على قائمة أو ساعة يشتغل مع أي رقم.
# apl-source:9

# apl-source:10
def باقي_موجب(أ, ب):
    # apl-source:11
    return أ % ب
# apl-source:12

# apl-source:13
for أ in [-1, 0, 3, 7, 13]:
    # apl-source:14
    print(أ, "->", باقي_موجب(أ, 5))
# apl-source:15

# apl-source:16
# فهرسة دائرية: العنصر اللي بعد الآخر هو الأول
# apl-source:17
أيام = ["سبت", "حد", "اتنين", "تلات"]
# apl-source:18
for إزاحة in [0, 1, 5, -1]:
    # apl-source:19
    print(إزاحة, أيام[باقي_موجب(إزاحة, len(أيام))])
# apl-source:20

# apl-source:21
# ساعة 12: الساعة 15 هي 3
# apl-source:22
for س in [0, 12, 15, 27]:
    # apl-source:23
    print(س, "->", باقي_موجب(س, 12))
# apl-source:24

# apl-source:25
# إزاحة حرف في الأبجدية
# apl-source:26
حروف = "abcdefghijklmnopqrstuvwxyz"
# apl-source:27
def إزاحة_حرف(ح, ن):
    # apl-source:28
    return حروف[باقي_موجب(حروف.index(ح) + ن, 26)]
# apl-source:29

# apl-source:30
print(إزاحة_حرف("x", 3), إزاحة_حرف("a", -1))
# apl-source:31

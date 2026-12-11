
# apl-source:1
# مثال 2120 — إزاحة قائمة
# apl-source:2
# Rotate a list
# apl-source:3
# Demonstrates: تقطيع، باقي، اتجاه
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2120-rotate-list.apl
# apl-source:6

# apl-source:7
# الإزاحة بتقسم القائمة عند نقطة وتبدل النصين.
# apl-source:8
# والباقي الموجب بيخلي الإزاحة تشتغل مع أي رقم، حتى الأكبر من الطول.
# apl-source:9

# apl-source:10
def أزح(ق, ن):
    # apl-source:11
    if len(ق) == 0:
        # apl-source:12
        return ق
    # apl-source:13
    ن = ن % len(ق)
    # apl-source:14
    return ق[len(ق) - ن:] + ق[:len(ق) - ن]
# apl-source:15

# apl-source:16
ق = [1, 2, 3, 4, 5]
# apl-source:17
print(أزح(ق, 0))
# apl-source:18
print(أزح(ق, 2))
# apl-source:19
print(أزح(ق, 5))
# apl-source:20
print(أزح(ق, 7))
# apl-source:21
print(أزح(ق, -1))
# apl-source:22

# apl-source:23
# نفس الحاجة بدوران متكرر، أوضح وأبطأ
# apl-source:24
def أزح_بحلقة(ق, ن):
    # apl-source:25
    نتيجة = list(ق)
    # apl-source:26
    for _ in range(ن % len(ق)):
        # apl-source:27
        نتيجة = [نتيجة[-1]] + نتيجة[:-1]
    # apl-source:28
    return نتيجة
# apl-source:29

# apl-source:30
print(أزح_بحلقة(ق, 2))
# apl-source:31

# apl-source:32
# الإزاحة على نص
# apl-source:33
print(أزح("abcde", 2))
# apl-source:34

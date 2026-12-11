
# apl-source:1
# مثال 2076 — عمليات على البتات
# apl-source:2
# Bit operations
# apl-source:3
# Demonstrates: &، |، ^، <<، >>، bin
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2076-bitwise-flags.apl
# apl-source:6

# apl-source:7
# على الأعداد الصحيحة، المعاملات دي بتشتغل على البتات مش على القيم.
# apl-source:8
# الإزاحة لليسار بتضرب في 2، ولليمين بتقسم على 2.
# apl-source:9

# apl-source:10
ن = 6
# apl-source:11
print(bin(ن))
# apl-source:12
print(ن & 3, ن | 1, ن ^ 3)
# apl-source:13
print(ن << 1, ن >> 1)
# apl-source:14

# apl-source:15
# فحص بت واحد: هل البت رقم 1 شغال؟
# apl-source:16
print(bool(ن & 2), bool(ن & 1))
# apl-source:17

# apl-source:18
# تشغيل وإطفاء بت
# apl-source:19
print(ن | 8, ن & ~2)
# apl-source:20

# apl-source:21
# الأعداد السالبة بالتمثيل التكميلي
# apl-source:22
print(bin(-1), -1 & 255)
# apl-source:23

# apl-source:24
# عدد البتات الشغالة
# apl-source:25
print(bin(ن).count("1"))
# apl-source:26

# apl-source:27
# الضرب والقسمة بالإزاحة
# apl-source:28
print(5 << 3, 40 >> 3)
# apl-source:29

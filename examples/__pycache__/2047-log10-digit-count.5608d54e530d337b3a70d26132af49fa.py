
# apl-source:1
# مثال 2047 — عدد الخانات باللوغاريتم
# apl-source:2
# Count digits with a logarithm
# apl-source:3
# Demonstrates: log10، ceil، floor، خانات
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2047-log10-digit-count.apl
# apl-source:6

# apl-source:7
# عدد خانات رقم صحيح = floor(log10(ن)) + 1.
# apl-source:8
# ولوغاريتم الأساس 2 بيقول كم بت محتاج.
# apl-source:9

# apl-source:10
import math
# apl-source:11

# apl-source:12
def عدد_الخانات(ن):
    # apl-source:13
    if ن == 0:
        # apl-source:14
        return 1
    # apl-source:15
    return math.floor(math.log10(abs(ن))) + 1
# apl-source:16

# apl-source:17
for ن in [0, 7, 42, 999, 1000, 123456]:
    # apl-source:18
    print(ن, عدد_الخانات(ن))
# apl-source:19

# apl-source:20
# المقارنة مع النص، وهي الأضمن
# apl-source:21
print(عدد_الخانات(999) == len(str(999)))
# apl-source:22

# apl-source:23
# لوغاريتم الأساس 2: كم بت لعدد
# apl-source:24
print(math.log2(8), math.log2(1024))
# apl-source:25
print(math.ceil(math.log2(1000)))
# apl-source:26

# apl-source:27
# لوغاريتم الأساس 10 لقيمة كبيرة
# apl-source:28
print(math.log10(1_000_000))
# apl-source:29

# apl-source:30
# ملاحظة: log10 لعدد عشري صغير بيرجع سالب
# apl-source:31
print(math.log10(0.01))
# apl-source:32

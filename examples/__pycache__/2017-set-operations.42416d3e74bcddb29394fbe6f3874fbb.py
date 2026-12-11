
# apl-source:1
# مثال 2017 — عمليات المجموعات
# apl-source:2
# Set operations
# apl-source:3
# Demonstrates: مصفوفة، اتحاد، تقاطع، فرق
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2017-set-operations.apl
# apl-source:6

# apl-source:7
# مصفوفة هي set. التكرار بيتشال لوحده، والترتيب مش مضمون.
# apl-source:8
# كل عملية ليها كلمة عربية و معامل في بايثون.
# apl-source:9

# apl-source:10
أ = set([1, 2, 3, 4])
# apl-source:11
ب = set([3, 4, 5])
# apl-source:12

# apl-source:13
print(sorted(أ.union(ب)))
# apl-source:14
print(sorted(أ.intersection(ب)))
# apl-source:15
print(sorted(أ.difference(ب)))
# apl-source:16
print(sorted(ب.difference(أ)))
# apl-source:17
print(sorted(أ ^ ب))
# apl-source:18

# apl-source:19
# المعاملات: | للاتحاد، & للتقاطع، - للفرق
# apl-source:20
print(sorted(أ | ب), sorted(أ & ب), sorted(أ - ب))
# apl-source:21

# apl-source:22
# إزالة التكرار من قائمة
# apl-source:23
أرقام = [3, 1, 3, 2, 1]
# apl-source:24
print(sorted(set(أرقام)))
# apl-source:25

# apl-source:26
# العضوية أسرع في المصفوفة منها في القائمة
# apl-source:27
print(3 in أ, 9 in أ)
# apl-source:28

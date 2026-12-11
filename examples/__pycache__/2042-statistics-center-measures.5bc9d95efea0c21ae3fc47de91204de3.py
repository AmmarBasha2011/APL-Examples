
# apl-source:1
# مثال 2042 — متوسط ووسيط ومنوال
# apl-source:2
# Mean, median and mode
# apl-source:3
# Demonstrates: statistics، مركز البيانات، فرق المتوسط والوسيط
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2042-statistics-center-measures.apl
# apl-source:6

# apl-source:7
# المتوسط بيتأثر بالقيم الشاذة، والوسيط لأ.
# apl-source:8
# المنوال هو القيمة الأكثر تكراراً.
# apl-source:9

# apl-source:10
import statistics
# apl-source:11

# apl-source:12
درجات = [70, 80, 90, 60, 100]
# apl-source:13
print(statistics.mean(درجات))
# apl-source:14
print(statistics.median(درجات))
# apl-source:15

# apl-source:16
# قائمة فيها قيمة شاذة واحدة
# apl-source:17
مع_شاذة = درجات + [1000]
# apl-source:18
print(statistics.mean(مع_شاذة))
# apl-source:19
print(statistics.median(مع_شاذة))
# apl-source:20

# apl-source:21
# الوسيط لقائمة زوجية = متوسط الوسطين
# apl-source:22
print(statistics.median([1, 2, 3, 4]))
# apl-source:23

# apl-source:24
# المنوال
# apl-source:25
print(statistics.mode([1, 2, 2, 3]))
# apl-source:26

# apl-source:27
# المتوسط من غير statistics
# apl-source:28
print(sum(درجات) / len(درجات))
# apl-source:29

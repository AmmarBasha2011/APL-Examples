
# apl-source:1
# مثال 2043 — تشتت البيانات
# apl-source:2
# Spread of the data
# apl-source:3
# Demonstrates: pstdev، stdev، المدى، التباين
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2043-statistics-spread-measures.apl
# apl-source:6

# apl-source:7
# pstdev للبيانات كلها، و stdev لعيّنة منها (بتقسم على ن-1).
# apl-source:8
# المدى بسيط: الأكبر ناقص الأصغر.
# apl-source:9

# apl-source:10
import statistics
# apl-source:11

# apl-source:12
أ = [2, 4, 4, 4, 5, 5, 7, 9]
# apl-source:13
ب = [4, 5, 5, 5, 5, 5, 5, 6]
# apl-source:14

# apl-source:15
print(statistics.mean(أ), statistics.mean(ب))
# apl-source:16
print(statistics.pstdev(أ), statistics.pstdev(ب))
# apl-source:17
print(statistics.stdev(أ))
# apl-source:18

# apl-source:19
# نفس المتوسط، تشتت مختلف
# apl-source:20
print(max(أ) - min(أ), max(ب) - min(ب))
# apl-source:21

# apl-source:22
# التباين هو مربع الانحراف المعياري
# apl-source:23
print(statistics.pvariance(أ), statistics.pstdev(أ) ** 2)
# apl-source:24

# apl-source:25
# مقارنة تشتت مجموعتين بأطوال مختلفة
# apl-source:26
print(statistics.pstdev([1, 2, 3]), statistics.pstdev([10, 20, 30]))
# apl-source:27

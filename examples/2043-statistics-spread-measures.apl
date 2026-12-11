# مثال 2043 — تشتت البيانات
# Spread of the data
# Demonstrates: pstdev، stdev، المدى، التباين
#
# Run:  python apl.py examples/2043-statistics-spread-measures.apl

# pstdev للبيانات كلها، و stdev لعيّنة منها (بتقسم على ن-1).
# المدى بسيط: الأكبر ناقص الأصغر.

استورد statistics

أ = [2, 4, 4, 4, 5, 5, 7, 9]
ب = [4, 5, 5, 5, 5, 5, 5, 6]

اطبع(statistics.mean(أ), statistics.mean(ب))
اطبع(statistics.pstdev(أ), statistics.pstdev(ب))
اطبع(statistics.stdev(أ))

# نفس المتوسط، تشتت مختلف
اطبع(max(أ) - min(أ), max(ب) - min(ب))

# التباين هو مربع الانحراف المعياري
اطبع(statistics.pvariance(أ), statistics.pstdev(أ) ** 2)

# مقارنة تشتت مجموعتين بأطوال مختلفة
اطبع(statistics.pstdev([1, 2, 3]), statistics.pstdev([10, 20, 30]))

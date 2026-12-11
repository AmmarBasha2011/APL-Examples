
# apl-source:1
# مثال 2091 — الفرق بين تاريخين
# apl-source:2
# The difference between two dates
# apl-source:3
# Demonstrates: date، timedelta، أيام وشهور
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2091-days-between-dates.apl
# apl-source:6

# apl-source:7
# طرح تاريخين بيرجع timedelta، و .days هو عدد الأيام.
# apl-source:8
# الاقتراض بين الشهور مش بسيط، فالأيام هي الوحدة الآمنة للحساب.
# apl-source:9

# apl-source:10
from datetime import date
# apl-source:11

# apl-source:12
بداية = date(2026, 1, 1)
# apl-source:13
نهاية = date(2026, 12, 11)
# apl-source:14
فرق = نهاية - بداية
# apl-source:15
print(فرق.days)
# apl-source:16

# apl-source:17
# عمر بالأيام
# apl-source:18
print((date(2026, 12, 11) - date(2000, 9, 9)).days)
# apl-source:19

# apl-source:20
# إضافة أيام لتاريخ
# apl-source:21
from datetime import timedelta
# apl-source:22
print(بداية + timedelta(days=30))
# apl-source:23
print(نهاية - timedelta(weeks=2))
# apl-source:24

# apl-source:25
# عدد الأسابيع الكاملة
# apl-source:26
print(فرق.days // 7, "أسابيع و", فرق.days % 7, "أيام")
# apl-source:27

# apl-source:28
# المقارنة بين التواريخ
# apl-source:29
print(بداية < نهاية, بداية == date(2026, 1, 1))
# apl-source:30

# apl-source:31
# الفرق في الساعات والدقايق
# apl-source:32
print(فرق.total_seconds() // 3600)
# apl-source:33

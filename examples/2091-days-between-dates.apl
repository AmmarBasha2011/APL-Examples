# مثال 2091 — الفرق بين تاريخين
# The difference between two dates
# Demonstrates: date، timedelta، أيام وشهور
#
# Run:  python apl.py examples/2091-days-between-dates.apl

# طرح تاريخين بيرجع timedelta، و .days هو عدد الأيام.
# الاقتراض بين الشهور مش بسيط، فالأيام هي الوحدة الآمنة للحساب.

من datetime استورد date

بداية = date(2026, 1, 1)
نهاية = date(2026, 12, 11)
فرق = نهاية - بداية
اطبع(فرق.days)

# عمر بالأيام
اطبع((date(2026, 12, 11) - date(2000, 9, 9)).days)

# إضافة أيام لتاريخ
من datetime استورد timedelta
اطبع(بداية + timedelta(days=30))
اطبع(نهاية - timedelta(weeks=2))

# عدد الأسابيع الكاملة
اطبع(فرق.days // 7, "أسابيع و", فرق.days % 7, "أيام")

# المقارنة بين التواريخ
اطبع(بداية < نهاية, بداية == date(2026, 1, 1))

# الفرق في الساعات والدقايق
اطبع(فرق.total_seconds() // 3600)

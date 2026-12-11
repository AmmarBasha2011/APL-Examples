
# apl-source:1
# مثال 2062 — ترتيب بحقل من سجل
# apl-source:2
# Sort by a field of a record
# apl-source:3
# Demonstrates: itemgetter، ترتيب، سجلات
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2062-itemgetter-sort-field.apl
# apl-source:6

# apl-source:7
# itemgetter(1) بترجع دالة بتاخد العنصر رقم 1، فبتنفع مفتاح ترتيب.
# apl-source:8
# أسرع وأوضح من لامبدا في الحالة البسيطة دي.
# apl-source:9

# apl-source:10
from operator import itemgetter
# apl-source:11

# apl-source:12
طلاب = [("سارة", 88), ("علي", 95), ("بدر", 70)]
# apl-source:13
print(sorted(طلاب, key=itemgetter(1)))
# apl-source:14
print(sorted(طلاب, key=itemgetter(1), reverse=True))
# apl-source:15
print(sorted(طلاب, key=itemgetter(0)))
# apl-source:16

# apl-source:17
# على قاموس
# apl-source:18
سجلات = [{"اسم": "سارة", "عمر": 22}, {"اسم": "علي", "عمر": 19}]
# apl-source:19
print(sorted(سجلات, key=itemgetter("عمر")))
# apl-source:20

# apl-source:21
# أكتر من حقل: الأول، وبعدين التاني
# apl-source:22
بيانات = [("ب", 2), ("أ", 3), ("أ", 1)]
# apl-source:23
print(sorted(بيانات, key=itemgetter(0, 1)))
# apl-source:24

# apl-source:25
# استخراج عمود كامل من قائمة سجلات
# apl-source:26
print(list(map(itemgetter(1), طلاب)))
# apl-source:27
print(list(map(itemgetter("اسم"), سجلات)))
# apl-source:28

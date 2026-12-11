# مثال 2062 — ترتيب بحقل من سجل
# Sort by a field of a record
# Demonstrates: itemgetter، ترتيب، سجلات
#
# Run:  python apl.py examples/2062-itemgetter-sort-field.apl

# itemgetter(1) بترجع دالة بتاخد العنصر رقم 1، فبتنفع مفتاح ترتيب.
# أسرع وأوضح من لامبدا في الحالة البسيطة دي.

من operator استورد itemgetter

طلاب = [("سارة", 88), ("علي", 95), ("بدر", 70)]
اطبع(sorted(طلاب, key=itemgetter(1)))
اطبع(sorted(طلاب, key=itemgetter(1), reverse=صواب))
اطبع(sorted(طلاب, key=itemgetter(0)))

# على قاموس
سجلات = [{"اسم": "سارة", "عمر": 22}, {"اسم": "علي", "عمر": 19}]
اطبع(sorted(سجلات, key=itemgetter("عمر")))

# أكتر من حقل: الأول، وبعدين التاني
بيانات = [("ب", 2), ("أ", 3), ("أ", 1)]
اطبع(sorted(بيانات, key=itemgetter(0, 1)))

# استخراج عمود كامل من قائمة سجلات
اطبع(list(map(itemgetter(1), طلاب)))
اطبع(list(map(itemgetter("اسم"), سجلات)))

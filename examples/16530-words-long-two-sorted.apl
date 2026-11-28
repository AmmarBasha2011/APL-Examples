# مثال 16530 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق أول حرفين، ونطلع الترتيب الأبجدي
# words filter long, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/16530-words-long-two-sorted.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو طول(w) > 3:
      r.أضف(w[:2])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("lazy list"), ["la", "li"], "حالة 2")
تأكد_يساوي(ف("garden quick forest forest bridge"), ["br", "fo", "fo", "ga", "qu"], "حالة 3")
تأكد_يساوي(ف("rocket pencil bridge stone dog silver fox"), ["br", "pe", "ro", "si", "st"], "حالة 4")
تأكد_يساوي(ف("jumps data rocket purple garden night river quick winter"), ["da", "ga", "ju", "ni", "pu", "qu", "ri", "ro", "wi"], "حالة 5")

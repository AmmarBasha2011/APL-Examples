# مثال 48231 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي
# words filter evlen, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/48231-words-evlen-two-desc.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange level silver"), ["si", "or"], "حالة 2")
تأكد_يساوي(ف("purple summer data tree ocean purple"), ["tr", "su", "pu", "pu", "da"], "حالة 3")
تأكد_يساوي(ف("cloud list lazy data stone"), ["li", "la", "da"], "حالة 4")
تأكد_يساوي(ف("orange level item over orange eye"), ["ov", "or", "or", "it"], "حالة 5")

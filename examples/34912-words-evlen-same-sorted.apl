# مثال 34912 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي
# words filter evlen, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34912-words-evlen-same-sorted.apl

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
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana window eye"), ["banana", "window"], "حالة 2")
تأكد_يساوي(ف("rocket forest the summer item window"), ["forest", "item", "rocket", "summer", "window"], "حالة 3")
تأكد_يساوي(ف("item river code orange dog the moon lazy"), ["code", "item", "lazy", "moon", "orange"], "حالة 4")
تأكد_يساوي(ف("garden quick cloud star quick list pencil night silver"), ["garden", "list", "pencil", "silver", "star"], "حالة 5")

# مثال 12813 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي
# words filter evlen, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/12813-words-evlen-same-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop"), ["loop"], "حالة 2")
تأكد_يساوي(ف("radar lazy purple forest"), ["purple", "lazy", "forest"], "حالة 3")
تأكد_يساوي(ف("yellow stone orange rocket fox over garden"), ["yellow", "rocket", "over", "orange", "garden"], "حالة 4")
تأكد_يساوي(ف("eye forest loop data river apple orange"), ["orange", "loop", "forest", "data"], "حالة 5")

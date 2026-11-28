# مثال 32693 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع أول عنصر
# words filter evlen, map same, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/32693-words-evlen-same-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("summer summer garden"), "summer", "حالة 2")
تأكد_يساوي(ف("jumps noon moon moon over apple"), "noon", "حالة 3")
تأكد_يساوي(ف("summer moon pencil forest moon stone window"), "summer", "حالة 4")
تأكد_يساوي(ف("list bridge silver light the market purple silver ocean"), "list", "حالة 5")

# مثال 34599 — جملة: ناخد الكلمات طولها زوجي، نطبّق آخر حرف، ونطلع أول عنصر
# words filter evlen, map last, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34599-words-evlen-last-first.apl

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
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("bridge"), "e", "حالة 2")
تأكد_يساوي(ف("rocket window stone light loop window"), "t", "حالة 3")
تأكد_يساوي(ف("moon code tree loop orange eye"), "n", "حالة 4")
تأكد_يساوي(ف("forest stone level banana summer loop over cloud"), "t", "حالة 5")

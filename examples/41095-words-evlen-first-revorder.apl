# مثال 41095 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع عكس الترتيب
# words filter evlen, map first, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41095-words-evlen-first-revorder.apl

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
      r.أضف(w[0])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone eye"), [], "حالة 2")
تأكد_يساوي(ف("over light forest quick market"), ["m", "f", "o"], "حالة 3")
تأكد_يساوي(ف("night window star market lazy summer garden orange"), ["o", "g", "s", "l", "m", "s", "w"], "حالة 4")
تأكد_يساوي(ف("yellow data data garden garden apple stone star quick"), ["s", "g", "g", "d", "d", "y"], "حالة 5")

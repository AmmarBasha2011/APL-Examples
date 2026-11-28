# مثال 23081 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق أول حرف، ونطلع أطول عنصر
# words filter exact, map first, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/23081-words-exact-first-longest.apl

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
    لو طول(w) == 5:
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud quick data"), "c", "حالة 2")
تأكد_يساوي(ف("item river tree river winter"), "r", "حالة 3")
تأكد_يساوي(ف("silver fox level dog tree ocean loop list"), "l", "حالة 4")
تأكد_يساوي(ف("over fox jumps noon item noon star code over"), "j", "حالة 5")

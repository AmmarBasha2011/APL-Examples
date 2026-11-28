# مثال 8354 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق أول حرفين، ونطلع أقصر عنصر
# words filter exact, map two, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/8354-words-exact-two-shortest.apl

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
    لو طول(w) == 4:
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("bridge bridge"), "", "حالة 2")
تأكد_يساوي(ف("moon list over item winter item"), "mo", "حالة 3")
تأكد_يساوي(ف("forest silver kayak brown bridge"), "", "حالة 4")
تأكد_يساوي(ف("list purple noon the level brown tent river tent"), "li", "حالة 5")

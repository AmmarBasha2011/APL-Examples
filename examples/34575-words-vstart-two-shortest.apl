# مثال 34575 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرفين، ونطلع أقصر عنصر
# words filter vstart, map two, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34575-words-vstart-two-shortest.apl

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
    لو w[0] في "aeiou":
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star fox light"), "", "حالة 2")
تأكد_يساوي(ف("yellow purple eye tent loop brown"), "ey", "حالة 3")
تأكد_يساوي(ف("tent planet kayak kayak orange data fox"), "or", "حالة 4")
تأكد_يساوي(ف("forest night light silver tree list tent moon"), "", "حالة 5")

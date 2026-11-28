# مثال 16090 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرف مع الطول، ونطلع أقصر عنصر
# words filter vstart, map tag, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/16090-words-vstart-tag-shortest.apl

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
      r.أضف(w[0] + str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow noon"), "", "حالة 2")
تأكد_يساوي(ف("planet pencil noon stone apple"), "a5", "حالة 3")
تأكد_يساوي(ف("yellow market yellow lazy garden cloud over"), "o4", "حالة 4")
تأكد_يساوي(ف("tent cloud window light tree moon river"), "", "حالة 5")

# مثال 17229 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق أول حرف، ونطلع أقصر عنصر
# words filter hasoo, map first, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/17229-words-hasoo-first-shortest.apl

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
    لو any([w[i] == w[i + 1] لكل i في range(طول(w) - 1)]):
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy brown yellow"), "y", "حالة 2")
تأكد_يساوي(ف("yellow radar light radar silver stone"), "y", "حالة 3")
تأكد_يساوي(ف("brown loop jumps banana noon level over"), "l", "حالة 4")
تأكد_يساوي(ف("market tent market tent market code banana pencil silver"), "", "حالة 5")

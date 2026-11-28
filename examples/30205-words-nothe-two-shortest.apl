# مثال 30205 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع أقصر عنصر
# words filter nothe, map two, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30205-words-nothe-two-shortest.apl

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
    لو w != "the":
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("kayak"), "ka", "حالة 2")
تأكد_يساوي(ف("garden window banana jumps"), "ga", "حالة 3")
تأكد_يساوي(ف("kayak purple apple loop radar"), "ka", "حالة 4")
تأكد_يساوي(ف("garden stone tent cloud brown market purple summer"), "ga", "حالة 5")

# مثال 10085 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع أقصر عنصر
# words filter evlen, map two, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/10085-words-evlen-two-shortest.apl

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
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("loop silver"), "lo", "حالة 2")
تأكد_يساوي(ف("planet stone summer quick data"), "pl", "حالة 3")
تأكد_يساوي(ف("stone radar rocket eye yellow fox garden"), "ro", "حالة 4")
تأكد_يساوي(ف("dog tent code item planet fox loop"), "te", "حالة 5")

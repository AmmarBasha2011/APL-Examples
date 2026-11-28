# مثال 10112 — جملة: ناخد الكلمات طولها زوجي، نطبّق طول الكلمة كنص، ونطلع أقصر عنصر
# words filter evlen, map len, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/10112-words-evlen-len-shortest.apl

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
      r.أضف(str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the loop light"), "4", "حالة 2")
تأكد_يساوي(ف("list eye cloud stone the jumps"), "4", "حالة 3")
تأكد_يساوي(ف("bridge rocket cloud stone bridge ocean apple"), "6", "حالة 4")
تأكد_يساوي(ف("fox jumps summer the brown cloud cloud light"), "6", "حالة 5")

# مثال 42838 — جملة: ناخد الكلمات طولها زوجي، نطبّق آخر حرف، ونطلع أقصر عنصر
# words filter evlen, map last, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/42838-words-evlen-last-shortest.apl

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
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list forest winter"), "t", "حالة 2")
تأكد_يساوي(ف("code quick yellow ocean item purple"), "e", "حالة 3")
تأكد_يساوي(ف("level tree yellow brown purple item"), "e", "حالة 4")
تأكد_يساوي(ف("apple eye river noon data code"), "n", "حالة 5")

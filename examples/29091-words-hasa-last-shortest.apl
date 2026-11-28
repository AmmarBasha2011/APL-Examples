# مثال 29091 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق آخر حرف، ونطلع أقصر عنصر
# words filter hasa, map last, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/29091-words-hasa-last-shortest.apl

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
    لو "a" في w:
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("planet"), "t", "حالة 2")
تأكد_يساوي(ف("cloud moon tent yellow kayak jumps"), "k", "حالة 3")
تأكد_يساوي(ف("forest eye pencil tree kayak list"), "k", "حالة 4")
تأكد_يساوي(ف("river noon radar code winter purple yellow light eye"), "r", "حالة 5")

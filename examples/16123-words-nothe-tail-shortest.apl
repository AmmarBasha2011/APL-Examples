# مثال 16123 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع أقصر عنصر
# words filter nothe, map tail, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/16123-words-nothe-tail-shortest.apl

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
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown cloud winter"), "rown", "حالة 2")
تأكد_يساوي(ف("stone garden loop orange banana"), "oop", "حالة 3")
تأكد_يساوي(ف("item star light purple lazy planet"), "tem", "حالة 4")
تأكد_يساوي(ف("stone light purple noon river ocean market the"), "oon", "حالة 5")

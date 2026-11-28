# مثال 31017 — جملة: ناخد الكلمات المتماثلة، نطبّق الكلمة بدون أول حرف، ونطلع أقصر عنصر
# words filter pal, map tail, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/31017-words-pal-tail-shortest.apl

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
    لو w == w[::-1]:
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon stone"), "", "حالة 2")
تأكد_يساوي(ف("noon eye eye fox forest winter"), "ye", "حالة 3")
تأكد_يساوي(ف("over planet eye kayak ocean jumps"), "ye", "حالة 4")
تأكد_يساوي(ف("purple night radar night fox dog bridge data"), "adar", "حالة 5")

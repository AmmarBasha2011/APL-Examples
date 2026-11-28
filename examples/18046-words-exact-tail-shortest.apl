# مثال 18046 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق الكلمة بدون أول حرف، ونطلع أقصر عنصر
# words filter exact, map tail, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18046-words-exact-tail-shortest.apl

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
    لو طول(w) == 4:
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange summer"), "", "حالة 2")
تأكد_يساوي(ف("star radar market pencil"), "tar", "حالة 3")
تأكد_يساوي(ف("rocket fox over data forest dog eye"), "ver", "حالة 4")
تأكد_يساوي(ف("eye forest level list garden jumps item quick river"), "ist", "حالة 5")

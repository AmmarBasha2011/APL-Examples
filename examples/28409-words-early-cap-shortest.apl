# مثال 28409 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الحرف الأول كبير، ونطلع أقصر عنصر
# words filter early, map cap, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28409-words-early-cap-shortest.apl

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
    لو w[0] < "m":
      r.أضف(w[0].علوي() + w[1:])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("summer garden market"), "Garden", "حالة 2")
تأكد_يساوي(ف("window winter yellow yellow"), "", "حالة 3")
تأكد_يساوي(ف("quick forest lazy orange ocean light noon"), "Lazy", "حالة 4")
تأكد_يساوي(ف("cloud radar yellow silver rocket eye"), "Eye", "حالة 5")

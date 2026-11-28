# مثال 8866 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الحرف الأول كبير، ونطلع أطول عنصر
# words filter early, map cap, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/8866-words-early-cap-longest.apl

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
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("loop"), "Loop", "حالة 2")
تأكد_يساوي(ف("item window bridge purple market item"), "Bridge", "حالة 3")
تأكد_يساوي(ف("banana radar brown noon river"), "Banana", "حالة 4")
تأكد_يساوي(ف("over quick silver winter tree list brown winter pencil"), "Brown", "حالة 5")

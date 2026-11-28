# مثال 17911 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق العكس بحروف كبيرة، ونطلع أطول عنصر
# words filter early, map revup, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/17911-words-early-revup-longest.apl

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
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light purple purple"), "THGIL", "حالة 2")
تأكد_يساوي(ف("tree eye pencil eye"), "EYE", "حالة 3")
تأكد_يساوي(ف("fox lazy river purple yellow over apple"), "ELPPA", "حالة 4")
تأكد_يساوي(ف("radar loop rocket radar cloud rocket jumps bridge"), "EGDIRB", "حالة 5")

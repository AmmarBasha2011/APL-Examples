# مثال 5872 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق التحويل لكبير، ونطلع الدمج بمسافة
# words filter late, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/5872-words-late-upper-join.apl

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
    لو w[0] >= "m":
      r.أضف(w.علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon"), "MOON", "حالة 2")
تأكد_يساوي(ف("data tent brown fox summer list"), "TENT SUMMER", "حالة 3")
تأكد_يساوي(ف("yellow fox yellow kayak window"), "YELLOW YELLOW WINDOW", "حالة 4")
تأكد_يساوي(ف("planet rocket level fox radar light loop kayak dog"), "PLANET ROCKET RADAR", "حالة 5")

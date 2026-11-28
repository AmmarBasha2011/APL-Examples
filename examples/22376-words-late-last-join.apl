# مثال 22376 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق آخر حرف، ونطلع الدمج بمسافة
# words filter late, map last, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/22376-words-late-last-join.apl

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
      r.أضف(w[-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("quick orange apple"), "k e", "حالة 2")
تأكد_يساوي(ف("purple banana pencil quick"), "e l k", "حالة 3")
تأكد_يساوي(ف("winter radar tree light stone forest lazy"), "r r e e", "حالة 4")
تأكد_يساوي(ف("jumps the jumps jumps silver planet noon list planet"), "e r t n t", "حالة 5")

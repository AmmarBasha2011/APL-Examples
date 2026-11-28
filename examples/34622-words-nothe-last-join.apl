# مثال 34622 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع الدمج بمسافة
# words filter nothe, map last, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34622-words-nothe-last-join.apl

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
      r.أضف(w[-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean"), "n", "حالة 2")
تأكد_يساوي(ف("silver lazy level cloud planet"), "r y l d t", "حالة 3")
تأكد_يساوي(ف("forest code silver code noon yellow jumps"), "t e r e n w s", "حالة 4")
تأكد_يساوي(ف("brown bridge banana brown quick pencil"), "n e a n k l", "حالة 5")

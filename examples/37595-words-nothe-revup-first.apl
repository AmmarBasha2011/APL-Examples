# مثال 37595 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع أول عنصر
# words filter nothe, map revup, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/37595-words-nothe-revup-first.apl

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
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud the"), "DUOLC", "حالة 2")
تأكد_يساوي(ف("apple list night lazy"), "ELPPA", "حالة 3")
تأكد_يساوي(ف("tent tree jumps kayak code quick eye"), "TNET", "حالة 4")
تأكد_يساوي(ف("list moon light silver pencil yellow"), "TSIL", "حالة 5")

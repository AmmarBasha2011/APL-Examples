# مثال 47421 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب
# words filter early, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/47421-words-early-revup-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night dog apple"), ["ELPPA", "GOD"], "حالة 2")
تأكد_يساوي(ف("lazy moon tree garden banana kayak"), ["KAYAK", "ANANAB", "NEDRAG", "YZAL"], "حالة 3")
تأكد_يساوي(ف("ocean silver window bridge river"), ["EGDIRB"], "حالة 4")
تأكد_يساوي(ف("bridge loop fox purple pencil fox the planet star"), ["XOF", "XOF", "POOL", "EGDIRB"], "حالة 5")

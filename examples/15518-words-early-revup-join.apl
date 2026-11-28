# مثال 15518 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة
# words filter early, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/15518-words-early-revup-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow radar winter"), "", "حالة 2")
تأكد_يساوي(ف("over forest window orange"), "TSEROF", "حالة 3")
تأكد_يساوي(ف("light brown bridge brown lazy apple"), "THGIL NWORB EGDIRB NWORB YZAL ELPPA", "حالة 4")
تأكد_يساوي(ف("winter banana loop radar eye item silver apple"), "ANANAB POOL EYE METI ELPPA", "حالة 5")

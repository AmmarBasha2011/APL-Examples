# مثال 8221 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب
# words filter early, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/8221-words-early-sortw-revorder.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("over rocket"), [], "حالة 2")
تأكد_يساوي(ف("window quick tent night data eye"), ["eey", "aadt"], "حالة 3")
تأكد_يساوي(ف("forest over radar data light over"), ["ghilt", "aadt", "eforst"], "حالة 4")
تأكد_يساوي(ف("loop light ocean forest bridge window over noon yellow"), ["bdegir", "eforst", "ghilt", "loop"], "حالة 5")

# مثال 34467 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق التحويل لكبير، ونطلع الدمج بمسافة
# words filter hasa, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34467-words-hasa-upper-join.apl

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
    لو "a" في w:
      r.أضف(w.علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tree"), "", "حالة 2")
تأكد_يساوي(ف("yellow window noon eye yellow"), "", "حالة 3")
تأكد_يساوي(ف("over kayak market yellow dog"), "KAYAK MARKET", "حالة 4")
تأكد_يساوي(ف("garden quick pencil over orange fox"), "GARDEN ORANGE", "حالة 5")

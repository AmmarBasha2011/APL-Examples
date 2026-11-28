# مثال 21569 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة
# words filter hasa, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/21569-words-hasa-revup-join.apl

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
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud radar window"), "RADAR", "حالة 2")
تأكد_يساوي(ف("loop planet ocean purple eye"), "TENALP NAECO", "حالة 3")
تأكد_يساوي(ف("tent data fox apple eye window"), "ATAD ELPPA", "حالة 4")
تأكد_يساوي(ف("fox apple winter fox summer lazy winter"), "ELPPA YZAL", "حالة 5")

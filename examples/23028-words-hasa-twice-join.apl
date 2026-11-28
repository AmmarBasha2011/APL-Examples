# مثال 23028 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة
# words filter hasa, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/23028-words-hasa-twice-join.apl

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
      r.أضف(w + w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("jumps rocket"), "", "حالة 2")
تأكد_يساوي(ف("data item silver lazy fox item"), "datadata lazylazy", "حالة 3")
تأكد_يساوي(ف("eye fox forest tree planet"), "planetplanet", "حالة 4")
تأكد_يساوي(ف("moon item data code list bridge stone data tree"), "datadata datadata", "حالة 5")

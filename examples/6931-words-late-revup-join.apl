# مثال 6931 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة
# words filter late, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6931-words-late-revup-join.apl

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
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night tree"), "THGIN EERT", "حالة 2")
تأكد_يساوي(ف("eye river code brown over"), "REVIR REVO", "حالة 3")
تأكد_يساوي(ف("item apple night stone pencil lazy silver"), "THGIN ENOTS LICNEP REVLIS", "حالة 4")
تأكد_يساوي(ف("level forest yellow silver loop item level"), "WOLLEY REVLIS", "حالة 5")

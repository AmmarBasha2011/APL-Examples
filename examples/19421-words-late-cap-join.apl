# مثال 19421 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة
# words filter late, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/19421-words-late-cap-join.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("noon"), "Noon", "حالة 2")
تأكد_يساوي(ف("forest eye tree star dog quick"), "Tree Star Quick", "حالة 3")
تأكد_يساوي(ف("window silver list river tree cloud stone dog"), "Window Silver River Tree Stone", "حالة 4")
تأكد_يساوي(ف("radar jumps eye tree window radar star rocket"), "Radar Tree Window Radar Star Rocket", "حالة 5")

# مثال 17418 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع الدمج بمسافة
# words filter nothe, map tag, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/17418-words-nothe-tag-join.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon"), "m4", "حالة 2")
تأكد_يساوي(ف("radar brown cloud dog"), "r5 b5 c5 d3", "حالة 3")
تأكد_يساوي(ف("purple item eye over winter noon over"), "p6 i4 e3 o4 w6 n4 o4", "حالة 4")
تأكد_يساوي(ف("winter tent river forest pencil jumps jumps apple"), "w6 t4 r5 f6 p6 j5 j5 a5", "حالة 5")

# مثال 40285 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة
# words filter hasa, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/40285-words-hasa-same-join.apl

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
      r.أضف(w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud stone lazy"), "lazy", "حالة 2")
تأكد_يساوي(ف("market silver fox winter market noon"), "market market", "حالة 3")
تأكد_يساوي(ف("lazy list cloud pencil star level noon"), "lazy star", "حالة 4")
تأكد_يساوي(ف("orange jumps star silver fox tent tree purple"), "orange star", "حالة 5")

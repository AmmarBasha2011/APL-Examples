# مثال 15487 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة كما هي، ونطلع أول عنصر
# words filter hasa, map same, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/15487-words-hasa-same-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange planet"), "orange", "حالة 2")
تأكد_يساوي(ف("quick pencil brown orange bridge"), "orange", "حالة 3")
تأكد_يساوي(ف("list brown eye garden bridge tent"), "garden", "حالة 4")
تأكد_يساوي(ف("loop over banana brown tree the silver"), "banana", "حالة 5")

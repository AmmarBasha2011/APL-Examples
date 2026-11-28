# مثال 32764 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع عدد المختلف
# words filter nothe, map same, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/32764-words-nothe-same-distinct.apl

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
      r.أضف(w)
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("noon star"), 2, "حالة 2")
تأكد_يساوي(ف("jumps quick rocket tent"), 4, "حالة 3")
تأكد_يساوي(ف("cloud purple over moon list"), 5, "حالة 4")
تأكد_يساوي(ف("brown jumps market ocean pencil stone winter loop"), 8, "حالة 5")

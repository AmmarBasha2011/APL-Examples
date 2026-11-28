# مثال 9118 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة كما هي، ونطلع عدد المختلف
# words filter late, map same, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/9118-words-late-same-distinct.apl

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
      r.أضف(w)
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("silver"), 1, "حالة 2")
تأكد_يساوي(ف("forest market window bridge kayak"), 2, "حالة 3")
تأكد_يساوي(ف("winter jumps forest garden ocean radar brown radar"), 3, "حالة 4")
تأكد_يساوي(ف("tent radar bridge ocean fox kayak over"), 4, "حالة 5")

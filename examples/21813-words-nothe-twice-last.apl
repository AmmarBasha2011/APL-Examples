# مثال 21813 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع آخر عنصر
# words filter nothe, map twice, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/21813-words-nothe-twice-last.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil"), "pencilpencil", "حالة 2")
تأكد_يساوي(ف("cloud list apple fox item the"), "itemitem", "حالة 3")
تأكد_يساوي(ف("item noon tree forest garden"), "gardengarden", "حالة 4")
تأكد_يساوي(ف("window purple garden code noon the"), "noonnoon", "حالة 5")

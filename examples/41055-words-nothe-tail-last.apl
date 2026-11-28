# مثال 41055 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع آخر عنصر
# words filter nothe, map tail, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41055-words-nothe-tail-last.apl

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
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean moon item"), "tem", "حالة 2")
تأكد_يساوي(ف("orange forest kayak level item over"), "ver", "حالة 3")
تأكد_يساوي(ف("fox market forest light level"), "evel", "حالة 4")
تأكد_يساوي(ف("loop winter forest purple purple light pencil"), "encil", "حالة 5")

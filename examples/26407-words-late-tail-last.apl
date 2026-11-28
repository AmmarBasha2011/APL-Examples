# مثال 26407 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بدون أول حرف، ونطلع آخر عنصر
# words filter late, map tail, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/26407-words-late-tail-last.apl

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
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window"), "indow", "حالة 2")
تأكد_يساوي(ف("yellow cloud fox window"), "indow", "حالة 3")
تأكد_يساوي(ف("garden market ocean orange garden lazy apple"), "range", "حالة 4")
تأكد_يساوي(ف("garden over silver over rocket winter over"), "ver", "حالة 5")

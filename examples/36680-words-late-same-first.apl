# مثال 36680 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة كما هي، ونطلع أول عنصر
# words filter late, map same, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/36680-words-late-same-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window"), "window", "حالة 2")
تأكد_يساوي(ف("pencil item moon eye market stone"), "pencil", "حالة 3")
تأكد_يساوي(ف("noon planet silver bridge night lazy fox silver"), "noon", "حالة 4")
تأكد_يساوي(ف("brown loop over window fox ocean"), "over", "حالة 5")

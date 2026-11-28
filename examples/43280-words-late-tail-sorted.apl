# مثال 43280 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي
# words filter late, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/43280-words-late-tail-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana dog banana"), [], "حالة 2")
تأكد_يساوي(ف("apple garden noon summer ocean list"), ["cean", "oon", "ummer"], "حالة 3")
تأكد_يساوي(ف("apple over river garden summer quick apple"), ["iver", "uick", "ummer", "ver"], "حالة 4")
تأكد_يساوي(ف("radar brown kayak eye list bridge star over star"), ["adar", "tar", "tar", "ver"], "حالة 5")

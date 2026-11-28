# مثال 18049 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق آخر حرف، ونطلع أول عنصر
# words filter late, map last, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18049-words-late-last-first.apl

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
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple list lazy"), "", "حالة 2")
تأكد_يساوي(ف("item silver cloud silver"), "r", "حالة 3")
تأكد_يساوي(ف("brown purple winter apple garden dog data"), "e", "حالة 4")
تأكد_يساوي(ف("jumps lazy lazy quick purple kayak the data eye"), "k", "حالة 5")

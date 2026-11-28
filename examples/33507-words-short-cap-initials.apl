# مثال 33507 — جملة: ناخد الكلمات الكلمات الأقصر من 4 حروف، نطبّق الحرف الأول كبير، ونطلع الحروف الأولى مدموجة
# words filter short, map cap, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/33507-words-short-cap-initials.apl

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
    لو طول(w) < 4:
      r.أضف(w[0].علوي() + w[1:])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("purple dog planet"), "D", "حالة 2")
تأكد_يساوي(ف("silver the banana noon cloud dog"), "TD", "حالة 3")
تأكد_يساوي(ف("stone kayak tree winter noon brown tree purple"), "", "حالة 4")
تأكد_يساوي(ف("planet planet over jumps purple pencil"), "", "حالة 5")

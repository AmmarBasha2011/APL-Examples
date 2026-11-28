# مثال 36213 — جملة: ناخد الكلمات المتماثلة، نطبّق الحرف الأول كبير، ونطلع الحروف الأولى مدموجة
# words filter pal, map cap, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/36213-words-pal-cap-initials.apl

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
    لو w == w[::-1]:
      r.أضف(w[0].علوي() + w[1:])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("planet"), "", "حالة 2")
تأكد_يساوي(ف("kayak eye summer radar planet"), "KER", "حالة 3")
تأكد_يساوي(ف("rocket orange list purple market loop loop tree"), "", "حالة 4")
تأكد_يساوي(ف("summer apple yellow stone code level noon night"), "LN", "حالة 5")

# مثال 36924 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق الكلمة بين نجمتين، ونطلع العدد
# words filter exact, map stars, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/36924-words-exact-stars-count.apl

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
    لو طول(w) == 4:
      r.أضف("*" + w + "*")
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("quick quick"), 0, "حالة 2")
تأكد_يساوي(ف("cloud radar garden silver"), 0, "حالة 3")
تأكد_يساوي(ف("stone noon over tent quick list rocket stone"), 4, "حالة 4")
تأكد_يساوي(ف("data planet light lazy code level radar"), 3, "حالة 5")

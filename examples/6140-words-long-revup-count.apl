# مثال 6140 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق العكس بحروف كبيرة، ونطلع العدد
# words filter long, map revup, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6140-words-long-revup-count.apl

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
    لو طول(w) > 5:
      r.أضف(w[::-1].علوي())
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("the yellow stone"), 1, "حالة 2")
تأكد_يساوي(ف("rocket summer rocket the the"), 3, "حالة 3")
تأكد_يساوي(ف("cloud tree bridge level loop silver"), 2, "حالة 4")
تأكد_يساوي(ف("cloud kayak planet garden orange orange tree dog"), 4, "حالة 5")

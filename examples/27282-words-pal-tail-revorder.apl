# مثال 27282 — جملة: ناخد الكلمات المتماثلة، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب
# words filter pal, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/27282-words-pal-tail-revorder.apl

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
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud night brown"), [], "حالة 2")
تأكد_يساوي(ف("list brown cloud fox"), [], "حالة 3")
تأكد_يساوي(ف("summer kayak bridge window loop list lazy"), ["ayak"], "حالة 4")
تأكد_يساوي(ف("moon noon eye orange brown quick pencil stone"), ["ye", "oon"], "حالة 5")

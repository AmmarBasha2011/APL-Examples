# مثال 35327 — جملة: ناخد الكلمات المتماثلة، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب
# words filter pal, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/35327-words-pal-cap-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon"), ["Noon"], "حالة 2")
تأكد_يساوي(ف("jumps bridge jumps kayak light"), ["Kayak"], "حالة 3")
تأكد_يساوي(ف("rocket purple noon level planet kayak loop banana"), ["Kayak", "Level", "Noon"], "حالة 4")
تأكد_يساوي(ف("lazy code brown summer lazy moon brown loop"), [], "حالة 5")

# مثال 49264 — جملة: ناخد الكلمات المتماثلة، نطبّق عكس الكلمة، ونطلع الدمج من غير مسافة
# words filter pal, map rev, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/49264-words-pal-rev-cat.apl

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
      r.أضف(w[::-1])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list radar loop"), "radar", "حالة 2")
تأكد_يساوي(ف("noon kayak tent dog"), "noonkayak", "حالة 3")
تأكد_يساوي(ف("forest ocean light level the over"), "level", "حالة 4")
تأكد_يساوي(ف("brown noon light list noon apple cloud"), "noonnoon", "حالة 5")

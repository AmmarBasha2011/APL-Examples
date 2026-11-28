# مثال 39382 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع عكس الترتيب
# words filter evlen, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/39382-words-evlen-two-revorder.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[:2])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden quick river"), ["ga"], "حالة 2")
تأكد_يساوي(ف("lazy ocean lazy data light"), ["da", "la", "la"], "حالة 3")
تأكد_يساوي(ف("summer purple list noon tent"), ["te", "no", "li", "pu", "su"], "حالة 4")
تأكد_يساوي(ف("loop item apple rocket tree list river"), ["li", "tr", "ro", "it", "lo"], "حالة 5")

# مثال 23523 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع آخر عنصر
# words filter evlen, map two, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/23523-words-evlen-two-last.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("planet"), "pl", "حالة 2")
تأكد_يساوي(ف("code planet rocket moon rocket cloud"), "ro", "حالة 3")
تأكد_يساوي(ف("night data planet dog garden banana"), "ba", "حالة 4")
تأكد_يساوي(ف("forest orange tree bridge window planet over tree"), "tr", "حالة 5")

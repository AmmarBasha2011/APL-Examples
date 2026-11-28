# مثال 34965 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع آخر عنصر
# words filter evlen, map rev, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34965-words-evlen-rev-last.apl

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
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown"), "", "حالة 2")
تأكد_يساوي(ف("planet yellow winter summer code"), "edoc", "حالة 3")
تأكد_يساوي(ف("garden data loop orange tent orange market pencil"), "licnep", "حالة 4")
تأكد_يساوي(ف("banana apple cloud moon rocket river"), "tekcor", "حالة 5")

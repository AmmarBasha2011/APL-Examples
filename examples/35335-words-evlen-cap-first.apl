# مثال 35335 — جملة: ناخد الكلمات طولها زوجي، نطبّق الحرف الأول كبير، ونطلع أول عنصر
# words filter evlen, map cap, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/35335-words-evlen-cap-first.apl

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
      r.أضف(w[0].علوي() + w[1:])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter moon"), "Winter", "حالة 2")
تأكد_يساوي(ف("garden tree garden noon dog over"), "Garden", "حالة 3")
تأكد_يساوي(ف("light river rocket eye garden light light purple"), "Rocket", "حالة 4")
تأكد_يساوي(ف("kayak over garden banana bridge dog summer winter fox"), "Over", "حالة 5")

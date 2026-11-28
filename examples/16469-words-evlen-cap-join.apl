# مثال 16469 — جملة: ناخد الكلمات طولها زوجي، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة
# words filter evlen, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/16469-words-evlen-cap-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver loop eye"), "Silver Loop", "حالة 2")
تأكد_يساوي(ف("kayak lazy level kayak pencil purple"), "Lazy Pencil Purple", "حالة 3")
تأكد_يساوي(ف("stone noon lazy planet tree level data"), "Noon Lazy Planet Tree Data", "حالة 4")
تأكد_يساوي(ف("night window tree silver kayak fox stone code"), "Window Tree Silver Code", "حالة 5")

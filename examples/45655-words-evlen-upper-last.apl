# مثال 45655 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع آخر عنصر
# words filter evlen, map upper, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/45655-words-evlen-upper-last.apl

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
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog window silver"), "SILVER", "حالة 2")
تأكد_يساوي(ف("purple lazy winter garden bridge eye"), "BRIDGE", "حالة 3")
تأكد_يساوي(ف("data apple rocket over river planet quick"), "PLANET", "حالة 4")
تأكد_يساوي(ف("quick tent forest rocket loop tent the"), "TENT", "حالة 5")

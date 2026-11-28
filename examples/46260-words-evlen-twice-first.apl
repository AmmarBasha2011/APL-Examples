# مثال 46260 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع أول عنصر
# words filter evlen, map twice, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/46260-words-evlen-twice-first.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver data"), "silversilver", "حالة 2")
تأكد_يساوي(ف("ocean star quick tent summer"), "starstar", "حالة 3")
تأكد_يساوي(ف("forest rocket over pencil code"), "forestforest", "حالة 4")
تأكد_يساوي(ف("river item radar noon summer night over planet pencil"), "itemitem", "حالة 5")

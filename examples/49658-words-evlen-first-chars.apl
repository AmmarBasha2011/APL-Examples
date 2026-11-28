# مثال 49658 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع مجموع الأطوال
# words filter evlen, map first, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/49658-words-evlen-first-chars.apl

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
      r.أضف(w[0])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("star winter"), 2, "حالة 2")
تأكد_يساوي(ف("forest cloud cloud rocket winter loop"), 4, "حالة 3")
تأكد_يساوي(ف("river winter silver market tree fox"), 4, "حالة 4")
تأكد_يساوي(ف("eye window summer code garden yellow radar"), 5, "حالة 5")

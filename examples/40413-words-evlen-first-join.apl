# مثال 40413 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع الدمج بمسافة
# words filter evlen, map first, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/40413-words-evlen-first-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy the"), "l", "حالة 2")
تأكد_يساوي(ف("rocket pencil loop quick forest window"), "r p l f w", "حالة 3")
تأكد_يساوي(ف("rocket purple tent tree market tent yellow apple"), "r p t t m t y", "حالة 4")
تأكد_يساوي(ف("the list yellow banana level brown"), "l y b", "حالة 5")

# مثال 8345 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع الدمج بمسافة
# words filter evlen, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/8345-words-evlen-two-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("summer"), "su", "حالة 2")
تأكد_يساوي(ف("pencil star yellow brown"), "pe st ye", "حالة 3")
تأكد_يساوي(ف("loop level planet summer over dog pencil silver"), "lo pl su ov pe si", "حالة 4")
تأكد_يساوي(ف("banana rocket banana code market tree"), "ba ro ba co ma tr", "حالة 5")

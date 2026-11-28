# مثال 26689 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع عدد المختلف
# words filter evlen, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/26689-words-evlen-first-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("window planet winter"), 2, "حالة 2")
تأكد_يساوي(ف("moon window star purple"), 4, "حالة 3")
تأكد_يساوي(ف("light data silver pencil code planet"), 4, "حالة 4")
تأكد_يساوي(ف("over dog noon fox lazy item"), 4, "حالة 5")

# مثال 33341 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف مع الطول، ونطلع الدمج بمسافة
# words filter evlen, map tag, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/33341-words-evlen-tag-join.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("river"), "", "حالة 2")
تأكد_يساوي(ف("garden quick quick orange list"), "g6 o6 l4", "حالة 3")
تأكد_يساوي(ف("night kayak ocean window jumps cloud river"), "w6", "حالة 4")
تأكد_يساوي(ف("fox window over silver banana summer winter tent pencil"), "w6 o4 s6 b6 s6 w6 t4 p6", "حالة 5")

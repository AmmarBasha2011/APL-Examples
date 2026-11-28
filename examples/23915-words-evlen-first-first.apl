# مثال 23915 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع أول عنصر
# words filter evlen, map first, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/23915-words-evlen-first-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden the forest"), "g", "حالة 2")
تأكد_يساوي(ف("dog eye dog eye moon radar"), "m", "حالة 3")
تأكد_يساوي(ف("planet loop summer orange ocean fox kayak"), "p", "حالة 4")
تأكد_يساوي(ف("market loop window tent item purple winter"), "m", "حالة 5")

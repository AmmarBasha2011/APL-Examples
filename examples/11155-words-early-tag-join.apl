# مثال 11155 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف مع الطول، ونطلع الدمج بمسافة
# words filter early, map tag, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/11155-words-early-tag-join.apl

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
    لو w[0] < "m":
      r.أضف(w[0] + str(طول(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night level quick"), "l5", "حالة 2")
تأكد_يساوي(ف("rocket pencil brown stone kayak orange"), "b5 k5", "حالة 3")
تأكد_يساوي(ف("noon tent purple summer silver window noon market"), "", "حالة 4")
تأكد_يساوي(ف("dog loop radar light stone moon data silver"), "d3 l4 l5 d4", "حالة 5")

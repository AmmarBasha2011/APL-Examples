# مثال 15813 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق أول حرف، ونطلع الدمج بمسافة
# words filter exact, map first, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/15813-words-exact-first-join.apl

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
    لو طول(w) == 5:
      r.أضف(w[0])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("eye yellow"), "", "حالة 2")
تأكد_يساوي(ف("data code river yellow silver stone"), "r s", "حالة 3")
تأكد_يساوي(ف("loop planet pencil apple bridge"), "a", "حالة 4")
تأكد_يساوي(ف("fox apple lazy garden orange apple yellow"), "a a", "حالة 5")

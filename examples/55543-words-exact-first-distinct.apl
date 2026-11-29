# مثال 55543 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق أول حرف، ونطلع عدد المختلف
# words filter exact, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/55543-words-exact-first-distinct.apl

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
    لو طول(w) == 4:
      r.أضف(w[0])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("radar"), 0, "حالة 2")
تأكد_يساوي(ف("market lazy the forest"), 1, "حالة 3")
تأكد_يساوي(ف("winter light forest garden dog the apple light"), 0, "حالة 4")
تأكد_يساوي(ف("dog tent tent data forest garden"), 2, "حالة 5")

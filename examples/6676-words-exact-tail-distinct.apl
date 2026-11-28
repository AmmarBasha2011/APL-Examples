# مثال 6676 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق الكلمة بدون أول حرف، ونطلع عدد المختلف
# words filter exact, map tail, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6676-words-exact-tail-distinct.apl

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
      r.أضف(w[1:])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("purple banana"), 0, "حالة 2")
تأكد_يساوي(ف("silver lazy ocean tree lazy purple"), 1, "حالة 3")
تأكد_يساوي(ف("quick rocket radar radar lazy star garden data"), 2, "حالة 4")
تأكد_يساوي(ف("jumps jumps noon over orange jumps item loop silver"), 1, "حالة 5")

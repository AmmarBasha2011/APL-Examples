# مثال 38001 — جملة: ناخد الكلمات المتماثلة، نطبّق آخر حرف، ونطلع أول عنصر
# words filter pal, map last, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/38001-words-pal-last-first.apl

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
    لو w == w[::-1]:
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar orange the"), "r", "حالة 2")
تأكد_يساوي(ف("kayak tree light winter brown summer"), "k", "حالة 3")
تأكد_يساوي(ف("dog ocean forest rocket brown cloud"), "", "حالة 4")
تأكد_يساوي(ف("over stone rocket apple market light noon market garden"), "n", "حالة 5")

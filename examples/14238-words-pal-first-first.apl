# مثال 14238 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرف، ونطلع أول عنصر
# words filter pal, map first, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/14238-words-pal-first-first.apl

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
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("summer light river"), "", "حالة 2")
تأكد_يساوي(ف("tree eye silver rocket noon"), "e", "حالة 3")
تأكد_يساوي(ف("stone jumps lazy market data brown kayak"), "k", "حالة 4")
تأكد_يساوي(ف("star forest eye banana river yellow ocean"), "e", "حالة 5")

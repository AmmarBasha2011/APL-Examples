# مثال 15639 — جملة: ناخد الكلمات المتماثلة، نطبّق آخر حرف، ونطلع عدد المختلف
# words filter pal, map last, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/15639-words-pal-last-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("light river river"), 0, "حالة 2")
تأكد_يساوي(ف("cloud moon forest radar"), 1, "حالة 3")
تأكد_يساوي(ف("loop lazy fox radar garden dog ocean brown"), 1, "حالة 4")
تأكد_يساوي(ف("eye code jumps planet radar window"), 2, "حالة 5")

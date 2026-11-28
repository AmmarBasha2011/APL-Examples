# مثال 24491 — جملة: ناخد الكلمات المتماثلة، نطبّق عكس الكلمة، ونطلع أقصر عنصر
# words filter pal, map rev, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/24491-words-pal-rev-shortest.apl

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
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange noon the"), "noon", "حالة 2")
تأكد_يساوي(ف("forest stone quick jumps"), "", "حالة 3")
تأكد_يساوي(ف("bridge apple yellow silver list"), "", "حالة 4")
تأكد_يساوي(ف("apple radar forest window quick over ocean brown"), "radar", "حالة 5")

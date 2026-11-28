# مثال 47840 — جملة: ناخد الكلمات طولها زوجي، نطبّق آخر حرف، ونطلع العدد
# words filter evlen, map last, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/47840-words-evlen-last-count.apl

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
      r.أضف(w[-1])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("pencil"), 1, "حالة 2")
تأكد_يساوي(ف("summer forest loop orange purple"), 5, "حالة 3")
تأكد_يساوي(ف("yellow loop loop fox cloud noon rocket"), 5, "حالة 4")
تأكد_يساوي(ف("light summer quick stone yellow fox orange over"), 4, "حالة 5")

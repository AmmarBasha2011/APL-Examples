# مثال 4925 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع العدد
# words filter evlen, map two, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/4925-words-evlen-two-count.apl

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
      r.أضف(w[:2])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("over"), 1, "حالة 2")
تأكد_يساوي(ف("radar summer the market purple light"), 3, "حالة 3")
تأكد_يساوي(ف("lazy light the silver summer radar data item"), 5, "حالة 4")
تأكد_يساوي(ف("rocket star tree bridge forest summer window garden"), 8, "حالة 5")

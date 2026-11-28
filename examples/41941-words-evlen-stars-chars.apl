# مثال 41941 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع مجموع الأطوال
# words filter evlen, map stars, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41941-words-evlen-stars-chars.apl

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
      r.أضف("*" + w + "*")
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("noon rocket winter"), 22, "حالة 2")
تأكد_يساوي(ف("jumps winter garden garden winter"), 32, "حالة 3")
تأكد_يساوي(ف("tent bridge tree brown star lazy"), 32, "حالة 4")
تأكد_يساوي(ف("bridge loop market window item level pencil pencil"), 52, "حالة 5")

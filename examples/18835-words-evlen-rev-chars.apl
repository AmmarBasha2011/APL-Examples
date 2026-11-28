# مثال 18835 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع مجموع الأطوال
# words filter evlen, map rev, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18835-words-evlen-rev-chars.apl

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
      r.أضف(w[::-1])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("quick silver forest"), 12, "حالة 2")
تأكد_يساوي(ف("bridge tree window bridge"), 22, "حالة 3")
تأكد_يساوي(ف("the apple summer rocket jumps eye"), 12, "حالة 4")
تأكد_يساوي(ف("brown cloud loop summer rocket summer apple"), 22, "حالة 5")

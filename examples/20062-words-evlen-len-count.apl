# مثال 20062 — جملة: ناخد الكلمات طولها زوجي، نطبّق طول الكلمة كنص، ونطلع العدد
# words filter evlen, map len, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/20062-words-evlen-len-count.apl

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
      r.أضف(str(طول(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("brown"), 0, "حالة 2")
تأكد_يساوي(ف("list summer market banana banana"), 5, "حالة 3")
تأكد_يساوي(ف("garden pencil loop rocket pencil list kayak"), 6, "حالة 4")
تأكد_يساوي(ف("river night rocket pencil bridge noon"), 4, "حالة 5")

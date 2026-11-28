# مثال 41613 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع العدد
# words filter evlen, map stars, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41613-words-evlen-stars-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("cloud code code"), 2, "حالة 2")
تأكد_يساوي(ف("list lazy window lazy eye tent"), 5, "حالة 3")
تأكد_يساوي(ف("item pencil list eye night pencil pencil"), 5, "حالة 4")
تأكد_يساوي(ف("stone tent quick eye banana brown planet"), 3, "حالة 5")

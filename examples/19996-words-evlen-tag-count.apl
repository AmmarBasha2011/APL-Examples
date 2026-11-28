# مثال 19996 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف مع الطول، ونطلع العدد
# words filter evlen, map tag, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/19996-words-evlen-tag-count.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("forest eye apple"), 1, "حالة 2")
تأكد_يساوي(ف("garden kayak purple forest bridge"), 4, "حالة 3")
تأكد_يساوي(ف("the star brown banana apple"), 2, "حالة 4")
تأكد_يساوي(ف("fox garden garden silver silver star rocket the window"), 7, "حالة 5")

# مثال 27985 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع أول عنصر
# words filter evlen, map rev, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/27985-words-evlen-rev-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code banana"), "edoc", "حالة 2")
تأكد_يساوي(ف("night the rocket forest brown"), "tekcor", "حالة 3")
تأكد_يساوي(ف("tent dog the tent moon"), "tnet", "حالة 4")
تأكد_يساوي(ف("noon window night forest stone jumps data rocket"), "noon", "حالة 5")

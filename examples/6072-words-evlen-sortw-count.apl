# مثال 6072 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع العدد
# words filter evlen, map sortw, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6072-words-evlen-sortw-count.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("radar"), 0, "حالة 2")
تأكد_يساوي(ف("orange list winter dog"), 3, "حالة 3")
تأكد_يساوي(ف("banana pencil bridge pencil code level orange"), 6, "حالة 4")
تأكد_يساوي(ف("quick eye tree planet stone light list"), 3, "حالة 5")

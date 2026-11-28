# مثال 30637 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع العدد
# words filter evlen, map rev, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30637-words-evlen-rev-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("tent market bridge"), 3, "حالة 2")
تأكد_يساوي(ف("item stone stone rocket apple banana"), 3, "حالة 3")
تأكد_يساوي(ف("data forest stone market star"), 4, "حالة 4")
تأكد_يساوي(ف("silver silver banana river bridge radar summer banana"), 6, "حالة 5")

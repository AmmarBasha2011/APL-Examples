# مثال 40513 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرفين، ونطلع العدد
# words filter hasa, map two, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/40513-words-hasa-two-count.apl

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
    لو "a" في w:
      r.أضف(w[:2])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("garden silver market"), 2, "حالة 2")
تأكد_يساوي(ف("bridge noon banana pencil market radar"), 3, "حالة 3")
تأكد_يساوي(ف("kayak radar tent quick the apple summer code"), 3, "حالة 4")
تأكد_يساوي(ف("stone summer stone quick purple summer kayak code"), 1, "حالة 5")

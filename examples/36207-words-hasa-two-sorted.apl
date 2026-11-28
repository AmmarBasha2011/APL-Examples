# مثال 36207 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرفين، ونطلع الترتيب الأبجدي
# words filter hasa, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/36207-words-hasa-two-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("summer kayak orange"), ["ka", "or"], "حالة 2")
تأكد_يساوي(ف("apple ocean tent cloud"), ["ap", "oc"], "حالة 3")
تأكد_يساوي(ف("data purple window river jumps jumps river"), ["da"], "حالة 4")
تأكد_يساوي(ف("apple winter ocean light night radar dog bridge"), ["ap", "oc", "ra"], "حالة 5")

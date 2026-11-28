# مثال 32295 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع العدد
# words filter hasa, map first, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/32295-words-hasa-first-count.apl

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
      r.أضف(w[0])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("over summer data"), 1, "حالة 2")
تأكد_يساوي(ف("over night window rocket tent orange"), 1, "حالة 3")
تأكد_يساوي(ف("jumps fox planet night lazy list star radar"), 4, "حالة 4")
تأكد_يساوي(ف("dog purple garden kayak garden planet lazy rocket"), 5, "حالة 5")

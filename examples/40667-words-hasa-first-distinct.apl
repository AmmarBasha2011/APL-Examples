# مثال 40667 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع عدد المختلف
# words filter hasa, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/40667-words-hasa-first-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("silver rocket apple"), 1, "حالة 2")
تأكد_يساوي(ف("the stone summer lazy"), 1, "حالة 3")
تأكد_يساوي(ف("cloud tree level brown banana"), 1, "حالة 4")
تأكد_يساوي(ف("purple code star eye ocean summer level jumps garden"), 3, "حالة 5")

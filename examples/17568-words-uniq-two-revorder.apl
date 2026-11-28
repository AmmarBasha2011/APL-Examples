# مثال 17568 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرفين، ونطلع عكس الترتيب
# words filter uniq, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/17568-words-uniq-two-revorder.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[:2])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("purple moon"), [], "حالة 2")
تأكد_يساوي(ف("silver level brown level"), ["br", "si"], "حالة 3")
تأكد_يساوي(ف("purple forest winter list moon the cloud quick"), ["qu", "cl", "th", "li", "wi", "fo"], "حالة 4")
تأكد_يساوي(ف("night pencil apple stone orange market lazy"), ["la", "ma", "or", "st", "pe", "ni"], "حالة 5")

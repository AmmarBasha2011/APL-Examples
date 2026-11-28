# مثال 11209 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع الدمج بمسافة
# words filter hasa, map first, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/11209-words-hasa-first-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy"), "l", "حالة 2")
تأكد_يساوي(ف("lazy loop list tent"), "l", "حالة 3")
تأكد_يساوي(ف("pencil tree lazy yellow bridge light silver fox"), "l", "حالة 4")
تأكد_يساوي(ف("rocket yellow moon garden garden list cloud rocket"), "g g", "حالة 5")

# مثال 10095 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب
# words filter hasa, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/10095-words-hasa-stars-revorder.apl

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
      r.أضف("*" + w + "*")
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone"), [], "حالة 2")
تأكد_يساوي(ف("dog data code pencil cloud"), ["*data*"], "حالة 3")
تأكد_يساوي(ف("jumps jumps river data river code ocean"), ["*ocean*", "*data*"], "حالة 4")
تأكد_يساوي(ف("rocket night apple over data stone"), ["*data*", "*apple*"], "حالة 5")

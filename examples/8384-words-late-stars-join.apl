# مثال 8384 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة
# words filter late, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/8384-words-late-stars-join.apl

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
    لو w[0] >= "m":
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow tent kayak"), "*yellow* *tent*", "حالة 2")
تأكد_يساوي(ف("stone fox forest over orange"), "*stone* *over* *orange*", "حالة 3")
تأكد_يساوي(ف("forest winter bridge ocean list"), "*winter* *ocean*", "حالة 4")
تأكد_يساوي(ف("tree tent quick garden noon yellow forest rocket"), "*tree* *tent* *quick* *noon* *yellow* *rocket*", "حالة 5")

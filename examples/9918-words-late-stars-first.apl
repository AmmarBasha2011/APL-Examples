# مثال 9918 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بين نجمتين، ونطلع أول عنصر
# words filter late, map stars, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/9918-words-late-stars-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("over kayak"), "*over*", "حالة 2")
تأكد_يساوي(ف("kayak apple dog market"), "*market*", "حالة 3")
تأكد_يساوي(ف("silver rocket jumps pencil noon tent cloud"), "*silver*", "حالة 4")
تأكد_يساوي(ف("dog orange orange quick over winter star garden noon"), "*orange*", "حالة 5")

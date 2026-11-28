# مثال 14893 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب
# words filter late, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/14893-words-late-stars-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("planet"), ["*planet*"], "حالة 2")
تأكد_يساوي(ف("banana quick code bridge jumps"), ["*quick*"], "حالة 3")
تأكد_يساوي(ف("kayak rocket apple banana moon"), ["*moon*", "*rocket*"], "حالة 4")
تأكد_يساوي(ف("stone pencil jumps yellow quick banana winter cloud garden"), ["*winter*", "*quick*", "*yellow*", "*pencil*", "*stone*"], "حالة 5")

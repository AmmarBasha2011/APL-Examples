# مثال 10091 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب
# words filter vstart, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/10091-words-vstart-stars-revorder.apl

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
    لو w[0] في "aeiou":
      r.أضف("*" + w + "*")
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana bridge"), [], "حالة 2")
تأكد_يساوي(ف("ocean fox night bridge winter garden"), ["*ocean*"], "حالة 3")
تأكد_يساوي(ف("noon list loop bridge summer"), [], "حالة 4")
تأكد_يساوي(ف("silver kayak eye purple lazy code"), ["*eye*"], "حالة 5")

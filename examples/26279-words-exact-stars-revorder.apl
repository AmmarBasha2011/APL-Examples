# مثال 26279 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب
# words filter exact, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/26279-words-exact-stars-revorder.apl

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
    لو طول(w) == 5:
      r.أضف("*" + w + "*")
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("code"), [], "حالة 2")
تأكد_يساوي(ف("star planet quick night tree"), ["*night*", "*quick*"], "حالة 3")
تأكد_يساوي(ف("code winter kayak noon cloud code"), ["*cloud*", "*kayak*"], "حالة 4")
تأكد_يساوي(ف("rocket orange forest cloud apple item forest night the"), ["*night*", "*apple*", "*cloud*"], "حالة 5")

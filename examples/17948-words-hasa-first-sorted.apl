# مثال 17948 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع الترتيب الأبجدي
# words filter hasa, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/17948-words-hasa-first-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window the"), [], "حالة 2")
تأكد_يساوي(ف("forest code summer code noon"), [], "حالة 3")
تأكد_يساوي(ف("apple light orange tree summer"), ["a", "o"], "حالة 4")
تأكد_يساوي(ف("quick cloud rocket market purple planet"), ["m", "p"], "حالة 5")

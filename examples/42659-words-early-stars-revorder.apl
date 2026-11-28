# مثال 42659 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب
# words filter early, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/42659-words-early-stars-revorder.apl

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
    لو w[0] < "m":
      r.أضف("*" + w + "*")
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("rocket apple stone"), ["*apple*"], "حالة 2")
تأكد_يساوي(ف("radar eye lazy the over ocean"), ["*lazy*", "*eye*"], "حالة 3")
تأكد_يساوي(ف("data the winter tent radar light river lazy"), ["*lazy*", "*light*", "*data*"], "حالة 4")
تأكد_يساوي(ف("market silver data brown banana moon eye"), ["*eye*", "*banana*", "*brown*", "*data*"], "حالة 5")

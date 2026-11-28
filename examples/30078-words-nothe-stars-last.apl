# مثال 30078 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع آخر عنصر
# words filter nothe, map stars, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30078-words-nothe-stars-last.apl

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
    لو w != "the":
      r.أضف("*" + w + "*")
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver night"), "*night*", "حالة 2")
تأكد_يساوي(ف("moon stone silver lazy"), "*lazy*", "حالة 3")
تأكد_يساوي(ف("rocket purple code summer window orange cloud over"), "*over*", "حالة 4")
تأكد_يساوي(ف("stone eye the code silver summer river list"), "*list*", "حالة 5")

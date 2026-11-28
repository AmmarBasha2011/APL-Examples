# مثال 36719 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق الكلمة بين نجمتين، ونطلع آخر عنصر
# words filter exact, map stars, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/36719-words-exact-stars-last.apl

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
    لو طول(w) == 4:
      r.أضف("*" + w + "*")
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox ocean quick"), "", "حالة 2")
تأكد_يساوي(ف("dog yellow quick lazy"), "*lazy*", "حالة 3")
تأكد_يساوي(ف("apple silver pencil market fox purple tree rocket"), "*tree*", "حالة 4")
تأكد_يساوي(ف("data winter light stone silver pencil"), "*data*", "حالة 5")

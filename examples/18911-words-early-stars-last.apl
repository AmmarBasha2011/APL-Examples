# مثال 18911 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع آخر عنصر
# words filter early, map stars, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18911-words-early-stars-last.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window garden river"), "*garden*", "حالة 2")
تأكد_يساوي(ف("the stone star list eye"), "*eye*", "حالة 3")
تأكد_يساوي(ف("lazy forest jumps dog radar data"), "*data*", "حالة 4")
تأكد_يساوي(ف("pencil brown rocket moon radar code cloud yellow bridge"), "*bridge*", "حالة 5")

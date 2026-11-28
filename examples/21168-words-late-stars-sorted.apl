# مثال 21168 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي
# words filter late, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/21168-words-late-stars-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("star orange"), ["*orange*", "*star*"], "حالة 2")
تأكد_يساوي(ف("star window eye fox fox orange"), ["*orange*", "*star*", "*window*"], "حالة 3")
تأكد_يساوي(ف("cloud window silver silver orange garden night"), ["*night*", "*orange*", "*silver*", "*silver*", "*window*"], "حالة 4")
تأكد_يساوي(ف("over list night purple orange item pencil night"), ["*night*", "*night*", "*orange*", "*over*", "*pencil*", "*purple*"], "حالة 5")

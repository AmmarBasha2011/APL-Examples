# مثال 10225 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق الكلمة بين نجمتين، ونطلع مجموع الأطوال
# words filter short, map stars, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/10225-words-short-stars-chars.apl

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
    لو طول(w) < 5:
      r.أضف("*" + w + "*")
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("market purple forest"), 0, "حالة 2")
تأكد_يساوي(ف("brown apple purple stone market tree"), 6, "حالة 3")
تأكد_يساوي(ف("purple noon night market window garden"), 6, "حالة 4")
تأكد_يساوي(ف("window planet lazy orange garden tree purple"), 12, "حالة 5")

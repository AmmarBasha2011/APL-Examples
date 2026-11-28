# مثال 16828 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بين نجمتين، ونطلع مجموع الأطوال
# words filter late, map stars, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/16828-words-late-stars-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("stone code market"), 15, "حالة 2")
تأكد_يساوي(ف("river star data data rocket tree"), 27, "حالة 3")
تأكد_يساوي(ف("summer star star yellow planet noon quick"), 49, "حالة 4")
تأكد_يساوي(ف("planet eye brown list star night yellow orange light"), 37, "حالة 5")

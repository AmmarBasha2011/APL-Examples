# مثال 22418 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق تكرار الكلمة، ونطلع مجموع الأطوال
# words filter late, map twice, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/22418-words-late-twice-chars.apl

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
      r.أضف(w + w)
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("garden"), 0, "حالة 2")
تأكد_يساوي(ف("tree cloud forest forest bridge"), 8, "حالة 3")
تأكد_يساوي(ف("jumps fox eye pencil bridge summer loop"), 24, "حالة 4")
تأكد_يساوي(ف("kayak stone loop rocket tent apple banana pencil purple"), 54, "حالة 5")

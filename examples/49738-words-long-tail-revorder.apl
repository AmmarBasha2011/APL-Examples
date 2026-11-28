# مثال 49738 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب
# words filter long, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/49738-words-long-tail-revorder.apl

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
    لو طول(w) > 4:
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("over"), [], "حالة 2")
تأكد_يساوي(ف("eye winter level the jumps silver"), ["ilver", "umps", "evel", "inter"], "حالة 3")
تأكد_يساوي(ف("tree noon quick jumps data lazy forest"), ["orest", "umps", "uick"], "حالة 4")
تأكد_يساوي(ف("data pencil window list garden bridge summer brown"), ["rown", "ummer", "ridge", "arden", "indow", "encil"], "حالة 5")

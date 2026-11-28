# مثال 7859 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب
# words filter vend, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/7859-words-vend-cap-revorder.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[0].علوي() + w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge yellow"), ["Bridge"], "حالة 2")
تأكد_يساوي(ف("planet forest loop stone list bridge"), ["Bridge", "Stone"], "حالة 3")
تأكد_يساوي(ف("silver apple quick winter purple lazy"), ["Purple", "Apple"], "حالة 4")
تأكد_يساوي(ف("window ocean apple over code orange eye yellow tree"), ["Tree", "Eye", "Orange", "Code", "Apple"], "حالة 5")

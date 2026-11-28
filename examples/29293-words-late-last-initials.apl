# مثال 29293 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق آخر حرف، ونطلع الحروف الأولى مدموجة
# words filter late, map last, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/29293-words-late-last-initials.apl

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
      r.أضف(w[-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("eye code banana"), "", "حالة 2")
تأكد_يساوي(ف("pencil eye loop list"), "l", "حالة 3")
تأكد_يساوي(ف("window rocket winter winter star stone apple"), "wtrrre", "حالة 4")
تأكد_يساوي(ف("tree noon window jumps brown tree winter"), "enwer", "حالة 5")

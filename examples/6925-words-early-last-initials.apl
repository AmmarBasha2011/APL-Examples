# مثال 6925 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق آخر حرف، ونطلع الحروف الأولى مدموجة
# words filter early, map last, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6925-words-early-last-initials.apl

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
      r.أضف(w[-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night moon light"), "t", "حالة 2")
تأكد_يساوي(ف("silver tent apple bridge"), "ee", "حالة 3")
تأكد_يساوي(ف("apple noon market over silver tree noon apple"), "ee", "حالة 4")
تأكد_يساوي(ف("code apple eye pencil garden winter ocean pencil"), "eeen", "حالة 5")

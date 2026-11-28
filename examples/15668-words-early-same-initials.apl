# مثال 15668 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة كما هي، ونطلع الحروف الأولى مدموجة
# words filter early, map same, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/15668-words-early-same-initials.apl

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
      r.أضف(w)
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange purple purple"), "", "حالة 2")
تأكد_يساوي(ف("window winter radar list cloud jumps"), "lcj", "حالة 3")
تأكد_يساوي(ف("pencil yellow kayak star list code jumps"), "klcj", "حالة 4")
تأكد_يساوي(ف("planet orange list data window data banana loop purple"), "lddbl", "حالة 5")

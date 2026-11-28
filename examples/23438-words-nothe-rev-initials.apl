# مثال 23438 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع الحروف الأولى مدموجة
# words filter nothe, map rev, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/23438-words-nothe-rev-initials.apl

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
    لو w != "the":
      r.أضف(w[::-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("data quick eye"), "ake", "حالة 2")
تأكد_يساوي(ف("star moon loop river orange"), "rnpre", "حالة 3")
تأكد_يساوي(ف("stone kayak garden noon dog purple list jumps"), "eknngets", "حالة 4")
تأكد_يساوي(ف("window noon code ocean item apple star light cloud"), "wnenmertd", "حالة 5")

# مثال 30028 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع الحروف الأولى مدموجة
# words filter nothe, map tail, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30028-words-nothe-tail-initials.apl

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
      r.أضف(w[1:])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("bridge"), "r", "حالة 2")
تأكد_يساوي(ف("window silver forest winter ocean"), "iioic", "حالة 3")
تأكد_يساوي(ف("code cloud market noon over night"), "olaovi", "حالة 4")
تأكد_يساوي(ف("loop stone orange tree fox market rocket pencil"), "otrroaoe", "حالة 5")

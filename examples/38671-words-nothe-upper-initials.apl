# مثال 38671 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع الحروف الأولى مدموجة
# words filter nothe, map upper, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/38671-words-nothe-upper-initials.apl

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
      r.أضف(w.علوي())
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("banana"), "B", "حالة 2")
تأكد_يساوي(ف("apple apple river apple"), "AARA", "حالة 3")
تأكد_يساوي(ف("list data rocket summer the orange light"), "LDRSOL", "حالة 4")
تأكد_يساوي(ف("silver noon ocean window data light moon"), "SNOWDLM", "حالة 5")

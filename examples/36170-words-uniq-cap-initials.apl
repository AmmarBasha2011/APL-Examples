# مثال 36170 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الحرف الأول كبير، ونطلع الحروف الأولى مدموجة
# words filter uniq, map cap, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/36170-words-uniq-cap-initials.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[0].علوي() + w[1:])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("data"), "", "حالة 2")
تأكد_يساوي(ف("radar ocean jumps fox"), "OJF", "حالة 3")
تأكد_يساوي(ف("summer loop jumps data data night yellow winter"), "JNW", "حالة 4")
تأكد_يساوي(ف("winter apple cloud night star rocket loop purple yellow"), "WCNSR", "حالة 5")

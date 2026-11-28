# مثال 47977 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع الحروف الأولى مدموجة
# words filter nothe, map first, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/47977-words-nothe-first-initials.apl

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
      r.أضف(w[0])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("over quick"), "oq", "حالة 2")
تأكد_يساوي(ف("kayak stone purple radar light river"), "ksprlr", "حالة 3")
تأكد_يساوي(ف("river list banana apple summer yellow the"), "rlbasy", "حالة 4")
تأكد_يساوي(ف("data stone code garden summer rocket"), "dscgsr", "حالة 5")

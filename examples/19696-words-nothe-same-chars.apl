# مثال 19696 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع مجموع الأطوال
# words filter nothe, map same, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/19696-words-nothe-same-chars.apl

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
      r.أضف(w)
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("ocean forest"), 11, "حالة 2")
تأكد_يساوي(ف("brown cloud list window jumps"), 25, "حالة 3")
تأكد_يساوي(ف("lazy item light forest apple river tent silver"), 39, "حالة 4")
تأكد_يساوي(ف("garden silver apple data lazy bridge"), 31, "حالة 5")

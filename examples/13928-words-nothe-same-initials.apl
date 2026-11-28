# مثال 13928 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع الحروف الأولى مدموجة
# words filter nothe, map same, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/13928-words-nothe-same-initials.apl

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
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest"), "f", "حالة 2")
تأكد_يساوي(ف("planet ocean yellow quick quick fox"), "poyqqf", "حالة 3")
تأكد_يساوي(ف("garden cloud bridge winter lazy garden purple"), "gcbwlgp", "حالة 4")
تأكد_يساوي(ف("market stone silver jumps fox lazy silver jumps"), "mssjflsj", "حالة 5")

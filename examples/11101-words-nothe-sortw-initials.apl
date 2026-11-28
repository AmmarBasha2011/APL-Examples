# مثال 11101 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع الحروف الأولى مدموجة
# words filter nothe, map sortw, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/11101-words-nothe-sortw-initials.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown loop"), "bl", "حالة 2")
تأكد_يساوي(ف("yellow apple dog summer star banana"), "eadeaa", "حالة 3")
تأكد_يساوي(ف("banana quick window moon list eye"), "acdmie", "حالة 4")
تأكد_يساوي(ف("forest stone cloud market data kayak pencil light"), "eecaaacg", "حالة 5")

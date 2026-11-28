# مثال 6500 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي
# words filter nothe, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6500-words-nothe-same-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("river"), ["river"], "حالة 2")
تأكد_يساوي(ف("yellow brown cloud item winter"), ["brown", "cloud", "item", "winter", "yellow"], "حالة 3")
تأكد_يساوي(ف("cloud lazy light rocket brown"), ["brown", "cloud", "lazy", "light", "rocket"], "حالة 4")
تأكد_يساوي(ف("forest apple banana over loop tent purple over rocket"), ["apple", "banana", "forest", "loop", "over", "over", "purple", "rocket", "tent"], "حالة 5")

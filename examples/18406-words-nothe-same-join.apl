# مثال 18406 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة
# words filter nothe, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18406-words-nothe-same-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy tent item"), "lazy tent item", "حالة 2")
تأكد_يساوي(ف("light eye kayak silver banana"), "light eye kayak silver banana", "حالة 3")
تأكد_يساوي(ف("apple river star code rocket the"), "apple river star code rocket", "حالة 4")
تأكد_يساوي(ف("planet purple planet tree silver moon night"), "planet purple planet tree silver moon night", "حالة 5")

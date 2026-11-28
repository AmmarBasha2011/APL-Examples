# مثال 20399 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي
# words filter late, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/20399-words-late-same-sorted.apl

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
    لو w[0] >= "m":
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("quick night planet"), ["night", "planet", "quick"], "حالة 2")
تأكد_يساوي(ف("stone planet quick window silver yellow"), ["planet", "quick", "silver", "stone", "window", "yellow"], "حالة 3")
تأكد_يساوي(ف("planet purple tree level eye bridge tree banana"), ["planet", "purple", "tree", "tree"], "حالة 4")
تأكد_يساوي(ف("night apple moon forest banana tent item eye"), ["moon", "night", "tent"], "حالة 5")

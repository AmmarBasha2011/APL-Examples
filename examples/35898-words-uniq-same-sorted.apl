# مثال 35898 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي
# words filter uniq, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/35898-words-uniq-same-sorted.apl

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
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("planet kayak"), ["planet"], "حالة 2")
تأكد_يساوي(ف("data planet bridge code river"), ["bridge", "code", "planet"], "حالة 3")
تأكد_يساوي(ف("moon data kayak stone loop"), ["stone"], "حالة 4")
تأكد_يساوي(ف("summer garden over brown light the forest planet eye"), ["brown", "forest", "garden", "light", "over", "planet", "the"], "حالة 5")

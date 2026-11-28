# مثال 27017 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي
# words filter long, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/27017-words-long-same-sorted.apl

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
    لو طول(w) > 3:
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud list"), ["cloud", "list"], "حالة 2")
تأكد_يساوي(ف("market kayak stone brown bridge kayak"), ["bridge", "brown", "kayak", "kayak", "market", "stone"], "حالة 3")
تأكد_يساوي(ف("radar item planet over brown forest"), ["brown", "forest", "item", "over", "planet", "radar"], "حالة 4")
تأكد_يساوي(ف("forest yellow the noon silver bridge silver"), ["bridge", "forest", "noon", "silver", "silver", "yellow"], "حالة 5")

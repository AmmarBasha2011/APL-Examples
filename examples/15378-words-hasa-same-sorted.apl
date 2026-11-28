# مثال 15378 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي
# words filter hasa, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/15378-words-hasa-same-sorted.apl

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
    لو "a" في w:
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("pencil loop"), [], "حالة 2")
تأكد_يساوي(ف("item the night moon"), [], "حالة 3")
تأكد_يساوي(ف("the eye rocket rocket lazy"), ["lazy"], "حالة 4")
تأكد_يساوي(ف("tree stone the planet dog garden quick"), ["garden", "planet"], "حالة 5")

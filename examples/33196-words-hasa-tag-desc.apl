# مثال 33196 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي العكسي
# words filter hasa, map tag, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/33196-words-hasa-tag-desc.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon lazy"), ["l4"], "حالة 2")
تأكد_يساوي(ف("stone window yellow banana quick market"), ["m6", "b6"], "حالة 3")
تأكد_يساوي(ف("bridge lazy radar brown kayak"), ["r5", "l4", "k5"], "حالة 4")
تأكد_يساوي(ف("over brown purple rocket banana orange rocket rocket stone"), ["o6", "b6"], "حالة 5")

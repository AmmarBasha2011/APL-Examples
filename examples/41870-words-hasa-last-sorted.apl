# مثال 41870 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق آخر حرف، ونطلع الترتيب الأبجدي
# words filter hasa, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41870-words-hasa-last-sorted.apl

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
      r.أضف(w[-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window"), [], "حالة 2")
تأكد_يساوي(ف("brown over brown lazy brown star"), ["r", "y"], "حالة 3")
تأكد_يساوي(ف("tent market apple garden silver data light star"), ["a", "e", "n", "r", "t"], "حالة 4")
تأكد_يساوي(ف("river data cloud lazy yellow window data lazy"), ["a", "a", "y", "y"], "حالة 5")

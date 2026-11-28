# مثال 47168 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق عكس الكلمة، ونطلع آخر عنصر
# words filter hasa, map rev, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/47168-words-hasa-rev-last.apl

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
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window lazy tent"), "yzal", "حالة 2")
تأكد_يساوي(ف("forest eye code forest orange light"), "egnaro", "حالة 3")
تأكد_يساوي(ف("moon list forest star rocket winter"), "rats", "حالة 4")
تأكد_يساوي(ف("cloud dog star level dog winter"), "rats", "حالة 5")

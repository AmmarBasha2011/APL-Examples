# مثال 28707 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي
# words filter hasa, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28707-words-hasa-stars-sorted.apl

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
      r.أضف("*" + w + "*")
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the list kayak"), ["*kayak*"], "حالة 2")
تأكد_يساوي(ف("purple river brown bridge noon ocean"), ["*ocean*"], "حالة 3")
تأكد_يساوي(ف("stone banana market item rocket night"), ["*banana*", "*market*"], "حالة 4")
تأكد_يساوي(ف("fox winter the level data orange kayak"), ["*data*", "*kayak*", "*orange*"], "حالة 5")

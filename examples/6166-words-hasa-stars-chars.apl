# مثال 6166 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بين نجمتين، ونطلع مجموع الأطوال
# words filter hasa, map stars, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6166-words-hasa-stars-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("noon level radar"), 7, "حالة 2")
تأكد_يساوي(ف("item data planet list"), 14, "حالة 3")
تأكد_يساوي(ف("winter market dog winter dog code purple market"), 16, "حالة 4")
تأكد_يساوي(ف("night brown tent tree market tree star"), 14, "حالة 5")

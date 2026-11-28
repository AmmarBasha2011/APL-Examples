# مثال 15383 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي
# words filter hasa, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/15383-words-hasa-two-desc.apl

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
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud lazy kayak"), ["la", "ka"], "حالة 2")
تأكد_يساوي(ف("night loop planet silver planet"), ["pl", "pl"], "حالة 3")
تأكد_يساوي(ف("the lazy orange the cloud ocean"), ["or", "oc", "la"], "حالة 4")
تأكد_يساوي(ف("light code loop radar dog pencil the star night"), ["st", "ra"], "حالة 5")

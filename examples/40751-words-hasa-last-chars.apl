# مثال 40751 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق آخر حرف، ونطلع مجموع الأطوال
# words filter hasa, map last, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/40751-words-hasa-last-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("cloud code summer"), 0, "حالة 2")
تأكد_يساوي(ف("pencil list silver ocean"), 1, "حالة 3")
تأكد_يساوي(ف("planet planet river light dog river kayak"), 3, "حالة 4")
تأكد_يساوي(ف("market light item night lazy light forest stone purple"), 2, "حالة 5")

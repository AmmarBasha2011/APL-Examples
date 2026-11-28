# مثال 49776 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق تكرار الكلمة، ونطلع أول عنصر
# words filter hasa, map twice, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/49776-words-hasa-twice-first.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest orange item"), "orangeorange", "حالة 2")
تأكد_يساوي(ف("window market eye fox noon"), "marketmarket", "حالة 3")
تأكد_يساوي(ف("stone forest bridge stone radar star fox brown"), "radarradar", "حالة 4")
تأكد_يساوي(ف("the moon brown fox star noon"), "starstar", "حالة 5")

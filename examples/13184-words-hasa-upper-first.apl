# مثال 13184 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق التحويل لكبير، ونطلع أول عنصر
# words filter hasa, map upper, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/13184-words-hasa-upper-first.apl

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
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night"), "", "حالة 2")
تأكد_يساوي(ف("light lazy river over"), "LAZY", "حالة 3")
تأكد_يساوي(ف("garden moon cloud cloud tree the code"), "GARDEN", "حالة 4")
تأكد_يساوي(ف("brown ocean purple lazy river yellow star"), "OCEAN", "حالة 5")

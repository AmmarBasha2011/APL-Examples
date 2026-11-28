# مثال 46104 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق تكرار الكلمة، ونطلع أقصر عنصر
# words filter long, map twice, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/46104-words-long-twice-shortest.apl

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
    لو طول(w) > 3:
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple dog star"), "starstar", "حالة 2")
تأكد_يساوي(ف("kayak data quick code item"), "datadata", "حالة 3")
تأكد_يساوي(ف("code radar the purple tree bridge"), "codecode", "حالة 4")
تأكد_يساوي(ف("dog data tent river orange bridge forest"), "datadata", "حالة 5")

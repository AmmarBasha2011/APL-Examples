# مثال 17613 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق آخر حرف، ونطلع عدد المختلف
# words filter hasa, map last, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/17613-words-hasa-last-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("summer lazy tree"), 1, "حالة 2")
تأكد_يساوي(ف("market yellow fox apple quick"), 2, "حالة 3")
تأكد_يساوي(ف("purple light brown star cloud data"), 2, "حالة 4")
تأكد_يساوي(ف("eye tent river forest rocket orange"), 1, "حالة 5")

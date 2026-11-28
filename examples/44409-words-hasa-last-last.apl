# مثال 44409 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق آخر حرف، ونطلع آخر عنصر
# words filter hasa, map last, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/44409-words-hasa-last-last.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple over the"), "e", "حالة 2")
تأكد_يساوي(ف("winter summer market level dog"), "t", "حالة 3")
تأكد_يساوي(ف("data silver list level ocean planet stone code"), "t", "حالة 4")
تأكد_يساوي(ف("rocket tree silver summer quick jumps tree"), "", "حالة 5")

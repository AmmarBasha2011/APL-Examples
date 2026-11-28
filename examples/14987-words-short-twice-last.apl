# مثال 14987 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق تكرار الكلمة، ونطلع آخر عنصر
# words filter short, map twice, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/14987-words-short-twice-last.apl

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
    لو طول(w) < 5:
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox loop"), "looploop", "حالة 2")
تأكد_يساوي(ف("river bridge moon the item"), "itemitem", "حالة 3")
تأكد_يساوي(ف("pencil stone noon tree moon radar moon tree"), "treetree", "حالة 4")
تأكد_يساوي(ف("silver garden cloud apple summer quick winter level"), "", "حالة 5")

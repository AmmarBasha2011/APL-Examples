# مثال 48771 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق تكرار الكلمة، ونطلع آخر عنصر
# words filter long, map twice, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/48771-words-long-twice-last.apl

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
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("banana the jumps"), "jumpsjumps", "حالة 2")
تأكد_يساوي(ف("market silver ocean yellow"), "yellowyellow", "حالة 3")
تأكد_يساوي(ف("level apple data tree jumps"), "jumpsjumps", "حالة 4")
تأكد_يساوي(ف("cloud ocean market noon noon jumps data"), "datadata", "حالة 5")

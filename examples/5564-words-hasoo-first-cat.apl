# مثال 5564 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق أول حرف، ونطلع الدمج من غير مسافة
# words filter hasoo, map first, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/5564-words-hasoo-first-cat.apl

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
    لو any([w[i] == w[i + 1] لكل i في range(طول(w) - 1)]):
      r.أضف(w[0])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("data"), "", "حالة 2")
تأكد_يساوي(ف("banana list orange cloud item summer"), "s", "حالة 3")
تأكد_يساوي(ف("rocket kayak eye river bridge star orange over"), "", "حالة 4")
تأكد_يساوي(ف("orange garden tree tree brown over"), "tt", "حالة 5")

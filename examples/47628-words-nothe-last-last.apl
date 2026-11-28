# مثال 47628 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع آخر عنصر
# words filter nothe, map last, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/47628-words-nothe-last-last.apl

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
    لو w != "the":
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night light"), "t", "حالة 2")
تأكد_يساوي(ف("noon winter orange level cloud tent"), "t", "حالة 3")
تأكد_يساوي(ف("banana the dog noon lazy ocean rocket"), "t", "حالة 4")
تأكد_يساوي(ف("star light kayak radar list summer brown data"), "a", "حالة 5")

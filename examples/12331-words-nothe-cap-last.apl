# مثال 12331 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع آخر عنصر
# words filter nothe, map cap, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/12331-words-nothe-cap-last.apl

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
      r.أضف(w[0].علوي() + w[1:])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code rocket ocean"), "Ocean", "حالة 2")
تأكد_يساوي(ف("tree dog night star"), "Star", "حالة 3")
تأكد_يساوي(ف("kayak forest rocket window noon night tent"), "Tent", "حالة 4")
تأكد_يساوي(ف("over bridge kayak winter banana quick bridge purple loop"), "Loop", "حالة 5")

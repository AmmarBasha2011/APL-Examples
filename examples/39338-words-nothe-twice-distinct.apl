# مثال 39338 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع عدد المختلف
# words filter nothe, map twice, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/39338-words-nothe-twice-distinct.apl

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
      r.أضف(w + w)
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("apple"), 1, "حالة 2")
تأكد_يساوي(ف("market planet rocket over"), 4, "حالة 3")
تأكد_يساوي(ف("cloud river apple winter level item silver purple"), 8, "حالة 4")
تأكد_يساوي(ف("moon planet night winter brown code tent orange"), 8, "حالة 5")

# مثال 28343 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع عدد المختلف
# words filter nothe, map last, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28343-words-nothe-last-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("fox river silver"), 2, "حالة 2")
تأكد_يساوي(ف("winter level light silver loop quick"), 5, "حالة 3")
تأكد_يساوي(ف("the tree river forest light eye code silver"), 3, "حالة 4")
تأكد_يساوي(ف("orange ocean fox bridge radar radar"), 4, "حالة 5")

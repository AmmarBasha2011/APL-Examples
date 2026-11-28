# مثال 34163 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرفين، ونطلع عدد المختلف
# words filter late, map two, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34163-words-late-two-distinct.apl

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
    لو w[0] >= "m":
      r.أضف(w[:2])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("moon"), 1, "حالة 2")
تأكد_يساوي(ف("banana window the item yellow lazy"), 3, "حالة 3")
تأكد_يساوي(ف("moon garden moon silver fox brown bridge"), 2, "حالة 4")
تأكد_يساوي(ف("over silver cloud light loop window light"), 3, "حالة 5")

# مثال 6115 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرف، ونطلع الدمج بمسافة
# words filter uniq, map first, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6115-words-uniq-first-join.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[0])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("banana list brown"), "l b", "حالة 2")
تأكد_يساوي(ف("kayak code level banana star orange"), "c s o", "حالة 3")
تأكد_يساوي(ف("data loop lazy over summer kayak"), "l o", "حالة 4")
تأكد_يساوي(ف("over tent over quick garden lazy pencil dog"), "o o q g l p d", "حالة 5")

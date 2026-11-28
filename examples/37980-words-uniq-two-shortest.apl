# مثال 37980 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرفين، ونطلع أقصر عنصر
# words filter uniq, map two, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/37980-words-uniq-two-shortest.apl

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
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night"), "ni", "حالة 2")
تأكد_يساوي(ف("silver summer market garden stone silver"), "si", "حالة 3")
تأكد_يساوي(ف("rocket silver loop noon purple cloud"), "ro", "حالة 4")
تأكد_يساوي(ف("night the market star light stone"), "ni", "حالة 5")

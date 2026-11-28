# مثال 41131 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرفين، ونطلع عدد المختلف
# words filter uniq, map two, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41131-words-uniq-two-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("level garden stone"), 2, "حالة 2")
تأكد_يساوي(ف("yellow night star silver market yellow"), 4, "حالة 3")
تأكد_يساوي(ف("market summer noon item tree summer purple apple"), 2, "حالة 4")
تأكد_يساوي(ف("quick over ocean the planet purple rocket"), 6, "حالة 5")

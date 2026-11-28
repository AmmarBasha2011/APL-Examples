# مثال 47553 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بدون أول حرف، ونطلع آخر عنصر
# words filter uniq, map tail, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/47553-words-uniq-tail-last.apl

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
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter garden"), "arden", "حالة 2")
تأكد_يساوي(ف("silver noon winter planet planet code"), "ode", "حالة 3")
تأكد_يساوي(ف("level dog yellow moon night winter window yellow"), "inter", "حالة 4")
تأكد_يساوي(ف("brown yellow kayak fox winter star over ocean river"), "cean", "حالة 5")

# مثال 29650 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي
# words filter uniq, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/29650-words-uniq-first-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye window eye"), [], "حالة 2")
تأكد_يساوي(ف("quick banana light list level light"), ["q", "l", "l", "l"], "حالة 3")
تأكد_يساوي(ف("loop quick fox market the yellow rocket code"), ["t", "r", "q", "m", "f", "c"], "حالة 4")
تأكد_يساوي(ف("purple stone level night purple pencil quick"), ["s", "q", "p", "n"], "حالة 5")

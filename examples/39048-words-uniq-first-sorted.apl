# مثال 39048 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرف، ونطلع الترتيب الأبجدي
# words filter uniq, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/39048-words-uniq-first-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light"), ["l"], "حالة 2")
تأكد_يساوي(ف("bridge yellow purple river star"), ["b", "s"], "حالة 3")
تأكد_يساوي(ف("level bridge river star window fox purple noon"), ["b", "f", "s"], "حالة 4")
تأكد_يساوي(ف("silver jumps item star list purple summer bridge"), ["b", "i", "j", "l", "s", "s"], "حالة 5")

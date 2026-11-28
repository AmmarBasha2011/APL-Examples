# مثال 4896 — جملة: ناخد الكلمات اللي طولها 3 بالظبط، نطبّق أول حرف، ونطلع الترتيب الأبجدي
# words filter exact, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/4896-words-exact-first-sorted.apl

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
    لو طول(w) == 3:
      r.أضف(w[0])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("jumps star purple"), [], "حالة 2")
تأكد_يساوي(ف("purple fox brown stone purple"), ["f"], "حالة 3")
تأكد_يساوي(ف("apple dog rocket purple stone fox rocket"), ["d", "f"], "حالة 4")
تأكد_يساوي(ف("dog radar rocket cloud stone rocket eye list banana"), ["d", "e"], "حالة 5")

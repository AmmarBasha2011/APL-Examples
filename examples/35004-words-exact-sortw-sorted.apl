# مثال 35004 — جملة: ناخد الكلمات اللي طولها 3 بالظبط، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي
# words filter exact, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/35004-words-exact-sortw-sorted.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox tent noon"), ["fox"], "حالة 2")
تأكد_يساوي(ف("moon code bridge light light"), [], "حالة 3")
تأكد_يساوي(ف("jumps code star list loop kayak yellow"), [], "حالة 4")
تأكد_يساوي(ف("bridge dog jumps river tree river moon"), ["dgo"], "حالة 5")

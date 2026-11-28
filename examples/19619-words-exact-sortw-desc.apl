# مثال 19619 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي
# words filter exact, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/19619-words-exact-sortw-desc.apl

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
    لو طول(w) == 6:
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("ocean forest"), ["eforst"], "حالة 2")
تأكد_يساوي(ف("tree forest stone code tent"), ["eforst"], "حالة 3")
تأكد_يساوي(ف("code fox jumps noon bridge quick yellow"), ["ellowy", "bdegir"], "حالة 4")
تأكد_يساوي(ف("jumps tent fox moon window fox"), ["dinoww"], "حالة 5")

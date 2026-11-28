# مثال 14189 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي
# words filter long, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/14189-words-long-sortw-sorted.apl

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
    لو طول(w) > 4:
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("silver orange the"), ["aegnor", "eilrsv"], "حالة 2")
تأكد_يساوي(ف("fox planet over summer banana window"), ["aaabnn", "aelnpt", "dinoww", "emmrsu"], "حالة 3")
تأكد_يساوي(ف("the moon item eye level ocean"), ["aceno", "eellv"], "حالة 4")
تأكد_يساوي(ف("forest night orange purple jumps jumps data"), ["aegnor", "eforst", "elppru", "ghint", "jmpsu", "jmpsu"], "حالة 5")

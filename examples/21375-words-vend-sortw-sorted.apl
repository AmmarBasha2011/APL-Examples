# مثال 21375 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي
# words filter vend, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/21375-words-vend-sortw-sorted.apl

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
    لو w[-1] في "aeiou":
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("data eye"), ["aadt", "eey"], "حالة 2")
تأكد_يساوي(ف("quick lazy quick brown"), [], "حالة 3")
تأكد_يساوي(ف("moon banana moon the tree the"), ["aaabnn", "eert", "eht", "eht"], "حالة 4")
تأكد_يساوي(ف("radar kayak noon cloud moon cloud loop"), [], "حالة 5")

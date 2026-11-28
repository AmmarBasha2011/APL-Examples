# مثال 42578 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي
# words filter late, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/42578-words-late-sortw-sorted.apl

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
    لو w[0] >= "m":
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night"), ["ghint"], "حالة 2")
تأكد_يساوي(ف("radar brown planet market data yellow"), ["aadrr", "aekmrt", "aelnpt", "ellowy"], "حالة 3")
تأكد_يساوي(ف("banana banana purple ocean bridge orange dog star"), ["aceno", "aegnor", "arst", "elppru"], "حالة 4")
تأكد_يساوي(ف("level orange purple night loop light"), ["aegnor", "elppru", "ghint"], "حالة 5")

# مثال 43440 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي
# words filter short, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/43440-words-short-sortw-desc.apl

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
    لو طول(w) < 6:
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level tent silver"), ["entt", "eellv"], "حالة 2")
تأكد_يساوي(ف("brown night brown yellow"), ["ghint", "bnorw", "bnorw"], "حالة 3")
تأكد_يساوي(ف("the brown tree purple the stone the stone"), ["enost", "enost", "eht", "eht", "eht", "eert", "bnorw"], "حالة 4")
تأكد_يساوي(ف("silver level lazy planet brown light garden dog"), ["ghilt", "eellv", "dgo", "bnorw", "alyz"], "حالة 5")

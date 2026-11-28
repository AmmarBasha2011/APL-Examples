# مثال 17910 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي
# words filter evlen, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/17910-words-evlen-sortw-desc.apl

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
    لو طول(w) % 2 == 0:
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("quick"), [], "حالة 2")
تأكد_يساوي(ف("quick dog item quick lazy forest"), ["eimt", "eforst", "alyz"], "حالة 3")
تأكد_يساوي(ف("silver bridge loop list loop apple"), ["loop", "loop", "ilst", "eilrsv", "bdegir"], "حالة 4")
تأكد_يساوي(ف("bridge tent rocket orange jumps star brown garden"), ["entt", "cekort", "bdegir", "arst", "aegnor", "adegnr"], "حالة 5")

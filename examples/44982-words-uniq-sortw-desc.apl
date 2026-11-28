# مثال 44982 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي
# words filter uniq, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/44982-words-uniq-sortw-desc.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market"), ["aekmrt"], "حالة 2")
تأكد_يساوي(ف("noon cloud window jumps pencil cloud"), ["jmpsu", "ceilnp", "cdlou", "cdlou"], "حالة 3")
تأكد_يساوي(ف("silver winter pencil kayak star window stone purple"), ["enost", "einrtw", "eilrsv", "ceilnp", "arst"], "حالة 4")
تأكد_يساوي(ف("lazy window cloud yellow radar item jumps list tree"), ["jmpsu", "ilst", "eimt", "cdlou", "alyz"], "حالة 5")

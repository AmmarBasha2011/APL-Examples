# مثال 38294 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي
# words filter nothe, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/38294-words-nothe-sortw-desc.apl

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
    لو w != "the":
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange quick item"), ["eimt", "cikqu", "aegnor"], "حالة 2")
تأكد_يساوي(ف("garden silver forest purple silver"), ["elppru", "eilrsv", "eilrsv", "eforst", "adegnr"], "حالة 3")
تأكد_يساوي(ف("night banana over bridge garden jumps"), ["jmpsu", "ghint", "eorv", "bdegir", "adegnr", "aaabnn"], "حالة 4")
تأكد_يساوي(ف("loop lazy over level purple moon light purple"), ["mnoo", "loop", "ghilt", "eorv", "elppru", "elppru", "eellv", "alyz"], "حالة 5")

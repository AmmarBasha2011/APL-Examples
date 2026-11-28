# مثال 31579 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي
# words filter nothe, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/31579-words-nothe-rev-desc.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown forest eye"), ["tserof", "nworb", "eye"], "حالة 2")
تأكد_يساوي(ف("noon radar dog eye apple lazy"), ["yzal", "radar", "noon", "god", "eye", "elppa"], "حالة 3")
تأكد_يساوي(ف("planet tent tree forest banana lazy"), ["yzal", "tserof", "tnet", "tenalp", "eert", "ananab"], "حالة 4")
تأكد_يساوي(ف("rocket cloud window brown forest level list"), ["wodniw", "tsil", "tserof", "tekcor", "nworb", "level", "duolc"], "حالة 5")

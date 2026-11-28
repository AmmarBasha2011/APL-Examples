# مثال 33552 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي
# words filter nothe, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/33552-words-nothe-rev-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog"), ["god"], "حالة 2")
تأكد_يساوي(ف("ocean winter window jumps banana banana"), ["ananab", "ananab", "naeco", "retniw", "spmuj", "wodniw"], "حالة 3")
تأكد_يساوي(ف("stone data radar orange code loop moon"), ["atad", "edoc", "egnaro", "enots", "noom", "pool", "radar"], "حالة 4")
تأكد_يساوي(ف("light loop dog planet river purple summer fox"), ["elprup", "god", "pool", "remmus", "revir", "tenalp", "thgil", "xof"], "حالة 5")

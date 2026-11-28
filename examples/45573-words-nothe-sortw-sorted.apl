# مثال 45573 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي
# words filter nothe, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/45573-words-nothe-sortw-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden pencil"), ["adegnr", "ceilnp"], "حالة 2")
تأكد_يساوي(ف("brown kayak orange yellow market river"), ["aakky", "aegnor", "aekmrt", "bnorw", "eirrv", "ellowy"], "حالة 3")
تأكد_يساوي(ف("bridge level brown data summer data"), ["aadt", "aadt", "bdegir", "bnorw", "eellv", "emmrsu"], "حالة 4")
تأكد_يساوي(ف("tent over cloud cloud light moon planet forest"), ["aelnpt", "cdlou", "cdlou", "eforst", "entt", "eorv", "ghilt", "mnoo"], "حالة 5")

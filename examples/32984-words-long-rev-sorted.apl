# مثال 32984 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي
# words filter long, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/32984-words-long-rev-sorted.apl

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
    لو طول(w) > 3:
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("data"), ["atad"], "حالة 2")
تأكد_يساوي(ف("lazy light radar apple jumps"), ["elppa", "radar", "spmuj", "thgil", "yzal"], "حالة 3")
تأكد_يساوي(ف("noon brown rocket ocean planet tree bridge"), ["eert", "egdirb", "naeco", "noon", "nworb", "tekcor", "tenalp"], "حالة 4")
تأكد_يساوي(ف("jumps the jumps orange winter garden loop"), ["egnaro", "nedrag", "pool", "retniw", "spmuj", "spmuj"], "حالة 5")

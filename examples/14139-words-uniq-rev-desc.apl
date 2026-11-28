# مثال 14139 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي
# words filter uniq, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/14139-words-uniq-rev-desc.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("list stone"), ["tsil", "enots"], "حالة 2")
تأكد_يساوي(ف("bridge window noon purple"), ["egdirb"], "حالة 3")
تأكد_يساوي(ف("item eye star data night"), ["thgin", "rats", "meti"], "حالة 4")
تأكد_يساوي(ف("loop stone apple eye forest orange item banana bridge"), ["tserof", "meti", "enots", "egnaro", "egdirb"], "حالة 5")

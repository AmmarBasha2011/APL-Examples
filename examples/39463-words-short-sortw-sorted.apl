# مثال 39463 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي
# words filter short, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/39463-words-short-sortw-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange"), [], "حالة 2")
تأكد_يساوي(ف("purple radar night ocean jumps garden"), ["aadrr", "aceno", "ghint", "jmpsu"], "حالة 3")
تأكد_يساوي(ف("banana radar night fox brown night"), ["aadrr", "bnorw", "fox", "ghint", "ghint"], "حالة 4")
تأكد_يساوي(ف("fox dog noon noon item dog apple loop level"), ["aelpp", "dgo", "dgo", "eellv", "eimt", "fox", "loop", "nnoo", "nnoo"], "حالة 5")

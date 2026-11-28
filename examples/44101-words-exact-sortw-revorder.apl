# مثال 44101 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب
# words filter exact, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/44101-words-exact-sortw-revorder.apl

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
    لو طول(w) == 5:
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop star"), [], "حالة 2")
تأكد_يساوي(ف("quick ocean level jumps brown tent"), ["bnorw", "jmpsu", "eellv", "aceno", "cikqu"], "حالة 3")
تأكد_يساوي(ف("bridge kayak moon cloud tent"), ["cdlou", "aakky"], "حالة 4")
تأكد_يساوي(ف("tent list stone summer jumps item list light stone"), ["enost", "ghilt", "jmpsu", "enost"], "حالة 5")

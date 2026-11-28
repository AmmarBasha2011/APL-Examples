# مثال 5944 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب
# words filter nothe, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/5944-words-nothe-sortw-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud stone"), ["enost", "cdlou"], "حالة 2")
تأكد_يساوي(ف("fox purple window jumps river"), ["eirrv", "jmpsu", "dinoww", "elppru", "fox"], "حالة 3")
تأكد_يساوي(ف("cloud stone winter rocket cloud"), ["cdlou", "cekort", "einrtw", "enost", "cdlou"], "حالة 4")
تأكد_يساوي(ف("the yellow quick item lazy bridge"), ["bdegir", "alyz", "eimt", "cikqu", "ellowy"], "حالة 5")

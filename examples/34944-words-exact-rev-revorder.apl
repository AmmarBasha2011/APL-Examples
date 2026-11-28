# مثال 34944 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق عكس الكلمة، ونطلع عكس الترتيب
# words filter exact, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34944-words-exact-rev-revorder.apl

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
    لو طول(w) == 4:
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item kayak cloud"), ["meti"], "حالة 2")
تأكد_يساوي(ف("garden window purple loop yellow"), ["pool"], "حالة 3")
تأكد_يساوي(ف("dog window item market dog"), ["meti"], "حالة 4")
تأكد_يساوي(ف("loop cloud data list eye the forest"), ["tsil", "atad", "pool"], "حالة 5")

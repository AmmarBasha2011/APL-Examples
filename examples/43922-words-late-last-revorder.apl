# مثال 43922 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق آخر حرف، ونطلع عكس الترتيب
# words filter late, map last, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/43922-words-late-last-revorder.apl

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
    لو w[0] >= "m":
      r.أضف(w[-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item moon"), ["n"], "حالة 2")
تأكد_يساوي(ف("banana apple purple rocket night"), ["t", "t", "e"], "حالة 3")
تأكد_يساوي(ف("stone data rocket tree window quick stone ocean"), ["n", "e", "k", "w", "e", "t", "e"], "حالة 4")
تأكد_يساوي(ف("market yellow the light the planet"), ["t", "e", "e", "w", "t"], "حالة 5")

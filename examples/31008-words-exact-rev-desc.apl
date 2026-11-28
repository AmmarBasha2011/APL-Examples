# مثال 31008 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي
# words filter exact, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/31008-words-exact-rev-desc.apl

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
    لو طول(w) == 6:
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("data"), [], "حالة 2")
تأكد_يساوي(ف("light quick lazy apple"), [], "حالة 3")
تأكد_يساوي(ف("list level jumps dog purple dog"), ["elprup"], "حالة 4")
تأكد_يساوي(ف("eye tree loop bridge item light river ocean forest"), ["tserof", "egdirb"], "حالة 5")

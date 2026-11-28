# مثال 10922 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق أول حرفين، ونطلع الترتيب الأبجدي
# words filter exact, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/10922-words-exact-two-sorted.apl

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
      r.أضف(w[:2])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown"), [], "حالة 2")
تأكد_يساوي(ف("item planet jumps dog apple"), ["it"], "حالة 3")
تأكد_يساوي(ف("rocket silver stone list apple radar winter"), ["li"], "حالة 4")
تأكد_يساوي(ف("yellow tree market forest moon summer purple the"), ["mo", "tr"], "حالة 5")

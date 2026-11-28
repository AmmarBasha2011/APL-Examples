# مثال 24797 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرفين، ونطلع الترتيب الأبجدي
# words filter vend, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/24797-words-vend-two-sorted.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[:2])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("star eye"), ["ey"], "حالة 2")
تأكد_يساوي(ف("quick list window rocket loop dog"), [], "حالة 3")
تأكد_يساوي(ف("the light silver banana dog list cloud light"), ["ba", "th"], "حالة 4")
تأكد_يساوي(ف("night bridge noon fox winter over winter bridge"), ["br", "br"], "حالة 5")

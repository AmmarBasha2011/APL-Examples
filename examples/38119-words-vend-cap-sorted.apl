# مثال 38119 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي
# words filter vend, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/38119-words-vend-cap-sorted.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("silver river noon"), [], "حالة 2")
تأكد_يساوي(ف("winter silver rocket fox"), [], "حالة 3")
تأكد_يساوي(ف("the orange tree yellow the window"), ["Orange", "The", "The", "Tree"], "حالة 4")
تأكد_يساوي(ف("garden jumps loop list forest cloud code radar"), ["Code"], "حالة 5")

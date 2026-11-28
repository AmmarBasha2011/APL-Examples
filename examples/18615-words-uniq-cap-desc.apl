# مثال 18615 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي
# words filter uniq, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18615-words-uniq-cap-desc.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow purple"), [], "حالة 2")
تأكد_يساوي(ف("stone data star ocean lazy"), ["Stone", "Star", "Ocean", "Lazy"], "حالة 3")
تأكد_يساوي(ف("purple item code window moon eye river"), ["Item", "Code"], "حالة 4")
تأكد_يساوي(ف("garden list winter eye garden tent banana"), ["Winter", "List", "Garden", "Garden"], "حالة 5")

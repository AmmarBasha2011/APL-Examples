# مثال 49875 — جملة: ناخد الكلمات الكلمات الأقصر من 4 حروف، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي
# words filter short, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/49875-words-short-revup-desc.apl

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
    لو طول(w) < 4:
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden river tent"), [], "حالة 2")
تأكد_يساوي(ف("kayak fox window market"), ["XOF"], "حالة 3")
تأكد_يساوي(ف("kayak fox night eye jumps ocean the kayak"), ["XOF", "EYE", "EHT"], "حالة 4")
تأكد_يساوي(ف("data silver list brown lazy lazy radar"), [], "حالة 5")

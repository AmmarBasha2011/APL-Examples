# مثال 18146 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي
# words filter uniq, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18146-words-uniq-revup-desc.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market"), ["TEKRAM"], "حالة 2")
تأكد_يساوي(ف("brown night tree river"), ["THGIN", "NWORB"], "حالة 3")
تأكد_يساوي(ف("orange code item data bridge light yellow light"), ["THGIL", "THGIL", "METI", "EGNARO", "EGDIRB", "EDOC"], "حالة 4")
تأكد_يساوي(ف("star star yellow lazy forest purple quick banana purple"), ["YZAL", "TSEROF", "RATS", "RATS", "KCIUQ"], "حالة 5")

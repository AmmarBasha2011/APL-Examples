# مثال 16625 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي
# words filter late, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/16625-words-late-cap-sorted.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night quick"), ["Night", "Quick"], "حالة 2")
تأكد_يساوي(ف("stone jumps jumps dog ocean list"), ["Ocean", "Stone"], "حالة 3")
تأكد_يساوي(ف("the star jumps rocket night list tent"), ["Night", "Rocket", "Star", "Tent", "The"], "حالة 4")
تأكد_يساوي(ف("tent brown banana radar planet tree stone"), ["Planet", "Radar", "Stone", "Tent", "Tree"], "حالة 5")

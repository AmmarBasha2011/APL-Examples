# مثال 22918 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي
# words filter late, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/22918-words-late-stars-desc.apl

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
      r.أضف("*" + w + "*")
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye"), [], "حالة 2")
تأكد_يساوي(ف("river brown orange night list winter"), ["*winter*", "*river*", "*orange*", "*night*"], "حالة 3")
تأكد_يساوي(ف("list pencil stone orange lazy star brown quick"), ["*stone*", "*star*", "*quick*", "*pencil*", "*orange*"], "حالة 4")
تأكد_يساوي(ف("code jumps window level kayak fox banana tent window"), ["*window*", "*window*", "*tent*"], "حالة 5")

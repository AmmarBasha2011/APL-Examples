# مثال 30012 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي
# words filter nothe, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30012-words-nothe-stars-sorted.apl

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
    لو w != "the":
      r.أضف("*" + w + "*")
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("quick rocket code"), ["*code*", "*quick*", "*rocket*"], "حالة 2")
تأكد_يساوي(ف("loop noon market ocean jumps"), ["*jumps*", "*loop*", "*market*", "*noon*", "*ocean*"], "حالة 3")
تأكد_يساوي(ف("garden over quick level radar eye pencil"), ["*eye*", "*garden*", "*level*", "*over*", "*pencil*", "*quick*", "*radar*"], "حالة 4")
تأكد_يساوي(ف("list yellow code night silver planet garden"), ["*code*", "*garden*", "*list*", "*night*", "*planet*", "*silver*", "*yellow*"], "حالة 5")

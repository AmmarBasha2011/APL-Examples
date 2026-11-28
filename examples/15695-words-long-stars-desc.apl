# مثال 15695 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي
# words filter long, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/15695-words-long-stars-desc.apl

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
    لو طول(w) > 3:
      r.أضف("*" + w + "*")
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light eye night"), ["*night*", "*light*"], "حالة 2")
تأكد_يساوي(ف("apple banana yellow eye over radar"), ["*yellow*", "*radar*", "*over*", "*banana*", "*apple*"], "حالة 3")
تأكد_يساوي(ف("yellow banana the silver list loop"), ["*yellow*", "*silver*", "*loop*", "*list*", "*banana*"], "حالة 4")
تأكد_يساوي(ف("pencil river moon noon noon dog silver rocket orange"), ["*silver*", "*rocket*", "*river*", "*pencil*", "*orange*", "*noon*", "*noon*", "*moon*"], "حالة 5")

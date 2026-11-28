# مثال 44075 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب
# words filter evlen, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/44075-words-evlen-stars-revorder.apl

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
    لو طول(w) % 2 == 0:
      r.أضف("*" + w + "*")
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light the"), [], "حالة 2")
تأكد_يساوي(ف("over forest summer garden tent yellow"), ["*yellow*", "*tent*", "*garden*", "*summer*", "*forest*", "*over*"], "حالة 3")
تأكد_يساوي(ف("list lazy moon lazy apple winter"), ["*winter*", "*lazy*", "*moon*", "*lazy*", "*list*"], "حالة 4")
تأكد_يساوي(ف("quick tree stone pencil radar data list rocket"), ["*rocket*", "*list*", "*data*", "*pencil*", "*tree*"], "حالة 5")

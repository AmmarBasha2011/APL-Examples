# مثال 17746 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب
# words filter nothe, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/17746-words-nothe-stars-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("rocket forest"), ["*forest*", "*rocket*"], "حالة 2")
تأكد_يساوي(ف("cloud bridge list over stone loop"), ["*loop*", "*stone*", "*over*", "*list*", "*bridge*", "*cloud*"], "حالة 3")
تأكد_يساوي(ف("kayak pencil night yellow noon"), ["*noon*", "*yellow*", "*night*", "*pencil*", "*kayak*"], "حالة 4")
تأكد_يساوي(ف("window radar yellow light ocean moon"), ["*moon*", "*ocean*", "*light*", "*yellow*", "*radar*", "*window*"], "حالة 5")

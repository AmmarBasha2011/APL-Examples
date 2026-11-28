# مثال 48999 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي
# words filter hasoo, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/48999-words-hasoo-stars-desc.apl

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
    لو any([w[i] == w[i + 1] لكل i في range(طول(w) - 1)]):
      r.أضف("*" + w + "*")
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree moon"), ["*tree*", "*moon*"], "حالة 2")
تأكد_يساوي(ف("market quick ocean brown yellow"), ["*yellow*"], "حالة 3")
تأكد_يساوي(ف("winter list window moon radar"), ["*moon*"], "حالة 4")
تأكد_يساوي(ف("quick list orange pencil star radar river over the"), [], "حالة 5")

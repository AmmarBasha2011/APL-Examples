# مثال 18149 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب
# words filter hasoo, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18149-words-hasoo-stars-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow moon loop"), ["*loop*", "*moon*", "*yellow*"], "حالة 2")
تأكد_يساوي(ف("planet dog planet rocket loop data"), ["*loop*"], "حالة 3")
تأكد_يساوي(ف("yellow market eye radar banana market"), ["*yellow*"], "حالة 4")
تأكد_يساوي(ف("ocean yellow garden code pencil item river purple"), ["*yellow*"], "حالة 5")

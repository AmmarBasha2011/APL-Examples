# مثال 16823 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق الكلمة كما هي، ونطلع عكس الترتيب
# words filter hasoo, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/16823-words-hasoo-same-revorder.apl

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
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree"), ["tree"], "حالة 2")
تأكد_يساوي(ف("garden kayak purple loop the"), ["loop"], "حالة 3")
تأكد_يساوي(ف("ocean the forest tree the bridge cloud apple"), ["apple", "tree"], "حالة 4")
تأكد_يساوي(ف("the garden data yellow river ocean forest"), ["yellow"], "حالة 5")

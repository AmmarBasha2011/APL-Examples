# مثال 5533 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب
# words filter hasoo, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/5533-words-hasoo-revup-revorder.apl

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
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge"), [], "حالة 2")
تأكد_يساوي(ف("forest kayak pencil tree eye code"), ["EERT"], "حالة 3")
تأكد_يساوي(ف("fox banana purple jumps window tent the"), [], "حالة 4")
تأكد_يساوي(ف("loop code apple eye code list yellow river"), ["WOLLEY", "ELPPA", "POOL"], "حالة 5")

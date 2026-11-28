# مثال 47023 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق تكرار الكلمة، ونطلع عكس الترتيب
# words filter late, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/47023-words-late-twice-revorder.apl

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
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the over the"), ["thethe", "overover", "thethe"], "حالة 2")
تأكد_يساوي(ف("river bridge banana over purple radar"), ["radarradar", "purplepurple", "overover", "riverriver"], "حالة 3")
تأكد_يساوي(ف("ocean river quick winter list"), ["winterwinter", "quickquick", "riverriver", "oceanocean"], "حالة 4")
تأكد_يساوي(ف("eye river eye tent quick list river"), ["riverriver", "quickquick", "tenttent", "riverriver"], "حالة 5")

# مثال 18123 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع الدمج بمسافة
# words filter nothe, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18123-words-nothe-upper-join.apl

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
      r.أضف(w.علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter quick"), "WINTER QUICK", "حالة 2")
تأكد_يساوي(ف("dog rocket kayak tree"), "DOG ROCKET KAYAK TREE", "حالة 3")
تأكد_يساوي(ف("apple kayak the pencil pencil kayak brown"), "APPLE KAYAK PENCIL PENCIL KAYAK BROWN", "حالة 4")
تأكد_يساوي(ف("fox radar purple banana yellow orange ocean data"), "FOX RADAR PURPLE BANANA YELLOW ORANGE OCEAN DATA", "حالة 5")

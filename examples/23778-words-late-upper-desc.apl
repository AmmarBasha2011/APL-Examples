# مثال 23778 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي
# words filter late, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/23778-words-late-upper-desc.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest item"), [], "حالة 2")
تأكد_يساوي(ف("quick dog night the rocket"), ["THE", "ROCKET", "QUICK", "NIGHT"], "حالة 3")
تأكد_يساوي(ف("orange dog garden ocean rocket star"), ["STAR", "ROCKET", "ORANGE", "OCEAN"], "حالة 4")
تأكد_يساوي(ف("jumps item brown river tree forest fox"), ["TREE", "RIVER"], "حالة 5")

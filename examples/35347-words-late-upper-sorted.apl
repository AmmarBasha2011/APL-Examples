# مثال 35347 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي
# words filter late, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/35347-words-late-upper-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden"), [], "حالة 2")
تأكد_يساوي(ف("lazy item eye winter summer apple"), ["SUMMER", "WINTER"], "حالة 3")
تأكد_يساوي(ف("banana tree level dog noon jumps night fox"), ["NIGHT", "NOON", "TREE"], "حالة 4")
تأكد_يساوي(ف("quick night banana garden window level cloud"), ["NIGHT", "QUICK", "WINDOW"], "حالة 5")

# مثال 13275 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي
# words filter early, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/13275-words-early-upper-sorted.apl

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
    لو w[0] < "m":
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple planet rocket"), ["APPLE"], "حالة 2")
تأكد_يساوي(ف("purple loop yellow light fox rocket"), ["FOX", "LIGHT", "LOOP"], "حالة 3")
تأكد_يساوي(ف("apple over dog banana apple jumps"), ["APPLE", "APPLE", "BANANA", "DOG", "JUMPS"], "حالة 4")
تأكد_يساوي(ف("moon the loop silver light river window noon"), ["LIGHT", "LOOP"], "حالة 5")

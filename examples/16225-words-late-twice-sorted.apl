# مثال 16225 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي
# words filter late, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/16225-words-late-twice-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("code"), [], "حالة 2")
تأكد_يساوي(ف("apple dog market level moon loop"), ["marketmarket", "moonmoon"], "حالة 3")
تأكد_يساوي(ف("light fox over banana list rocket light"), ["overover", "rocketrocket"], "حالة 4")
تأكد_يساوي(ف("winter winter item planet star tent"), ["planetplanet", "starstar", "tenttent", "winterwinter", "winterwinter"], "حالة 5")

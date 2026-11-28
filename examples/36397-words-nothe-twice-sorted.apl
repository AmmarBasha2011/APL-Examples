# مثال 36397 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي
# words filter nothe, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/36397-words-nothe-twice-sorted.apl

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
      r.أضف(w + w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye"), ["eyeeye"], "حالة 2")
تأكد_يساوي(ف("river level winter loop rocket ocean"), ["levellevel", "looploop", "oceanocean", "riverriver", "rocketrocket", "winterwinter"], "حالة 3")
تأكد_يساوي(ف("planet item planet brown quick"), ["brownbrown", "itemitem", "planetplanet", "planetplanet", "quickquick"], "حالة 4")
تأكد_يساوي(ف("quick the tent rocket lazy apple over night"), ["appleapple", "lazylazy", "nightnight", "overover", "quickquick", "rocketrocket", "tenttent"], "حالة 5")

# مثال 19598 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع عكس الترتيب
# words filter nothe, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/19598-words-nothe-twice-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("list"), ["listlist"], "حالة 2")
تأكد_يساوي(ف("stone summer fox radar"), ["radarradar", "foxfox", "summersummer", "stonestone"], "حالة 3")
تأكد_يساوي(ف("winter dog yellow purple item code lazy"), ["lazylazy", "codecode", "itemitem", "purplepurple", "yellowyellow", "dogdog", "winterwinter"], "حالة 4")
تأكد_يساوي(ف("ocean item lazy tree fox forest market apple orange"), ["orangeorange", "appleapple", "marketmarket", "forestforest", "foxfox", "treetree", "lazylazy", "itemitem", "oceanocean"], "حالة 5")

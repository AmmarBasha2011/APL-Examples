# مثال 45592 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي
# words filter short, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/45592-words-short-twice-desc.apl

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
    لو طول(w) < 6:
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("purple"), [], "حالة 2")
تأكد_يساوي(ف("planet stone night market"), ["stonestone", "nightnight"], "حالة 3")
تأكد_يساوي(ف("summer fox garden summer moon"), ["moonmoon", "foxfox"], "حالة 4")
تأكد_يساوي(ف("ocean light over the dog bridge planet list"), ["thethe", "overover", "oceanocean", "listlist", "lightlight", "dogdog"], "حالة 5")

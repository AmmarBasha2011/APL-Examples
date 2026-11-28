# مثال 49504 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة
# words filter long, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/49504-words-long-twice-join.apl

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
    لو طول(w) > 4:
      r.أضف(w + w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver"), "silversilver", "حالة 2")
تأكد_يساوي(ف("tent night bridge bridge noon"), "nightnight bridgebridge bridgebridge", "حالة 3")
تأكد_يساوي(ف("level kayak light bridge night"), "levellevel kayakkayak lightlight bridgebridge nightnight", "حالة 4")
تأكد_يساوي(ف("banana data garden purple orange radar radar winter stone"), "bananabanana gardengarden purplepurple orangeorange radarradar radarradar winterwinter stonestone", "حالة 5")

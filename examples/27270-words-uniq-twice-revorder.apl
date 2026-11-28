# مثال 27270 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع عكس الترتيب
# words filter uniq, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/27270-words-uniq-twice-revorder.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("purple code"), ["codecode"], "حالة 2")
تأكد_يساوي(ف("winter data planet night brown"), ["brownbrown", "nightnight", "planetplanet", "winterwinter"], "حالة 3")
تأكد_يساوي(ف("radar river over purple over yellow brown code"), ["codecode", "brownbrown", "overover", "overover"], "حالة 4")
تأكد_يساوي(ف("yellow garden ocean stone stone bridge list"), ["listlist", "bridgebridge", "stonestone", "stonestone", "oceanocean", "gardengarden"], "حالة 5")

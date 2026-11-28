# مثال 28338 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي
# words filter exact, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28338-words-exact-twice-sorted.apl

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
    لو طول(w) == 6:
      r.أضف(w + w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the noon jumps"), [], "حالة 2")
تأكد_يساوي(ف("star dog orange quick apple apple"), ["orangeorange"], "حالة 3")
تأكد_يساوي(ف("lazy banana garden garden ocean banana bridge"), ["bananabanana", "bananabanana", "bridgebridge", "gardengarden", "gardengarden"], "حالة 4")
تأكد_يساوي(ف("orange silver dog night list river"), ["orangeorange", "silversilver"], "حالة 5")

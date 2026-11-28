# مثال 21751 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي
# words filter early, map tag, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/21751-words-early-tag-sorted.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("silver winter"), [], "حالة 2")
تأكد_يساوي(ف("banana loop banana tent eye over"), ["b6", "b6", "e3", "l4"], "حالة 3")
تأكد_يساوي(ف("tree item forest bridge moon night moon purple"), ["b6", "f6", "i4"], "حالة 4")
تأكد_يساوي(ف("summer window tree banana the tent night"), ["b6"], "حالة 5")

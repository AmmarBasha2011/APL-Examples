# مثال 5439 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي
# words filter nothe, map tag, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/5439-words-nothe-tag-sorted.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window list"), ["l4", "w6"], "حالة 2")
تأكد_يساوي(ف("winter rocket the bridge banana"), ["b6", "b6", "r6", "w6"], "حالة 3")
تأكد_يساوي(ف("moon winter banana night jumps"), ["b6", "j5", "m4", "n5", "w6"], "حالة 4")
تأكد_يساوي(ف("ocean eye tree silver summer loop cloud"), ["c5", "e3", "l4", "o5", "s6", "s6", "t4"], "حالة 5")

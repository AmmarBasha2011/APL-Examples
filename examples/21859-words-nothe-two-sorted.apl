# مثال 21859 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع الترتيب الأبجدي
# words filter nothe, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/21859-words-nothe-two-sorted.apl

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
      r.أضف(w[:2])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud"), ["cl"], "حالة 2")
تأكد_يساوي(ف("item radar over noon market"), ["it", "ma", "no", "ov", "ra"], "حالة 3")
تأكد_يساوي(ف("brown eye apple ocean quick winter river bridge"), ["ap", "br", "br", "ey", "oc", "qu", "ri", "wi"], "حالة 4")
تأكد_يساوي(ف("tent code bridge moon item eye ocean radar"), ["br", "co", "ey", "it", "mo", "oc", "ra", "te"], "حالة 5")

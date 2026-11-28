# مثال 37952 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي العكسي
# words filter nothe, map tag, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/37952-words-nothe-tag-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("star kayak banana"), ["s4", "k5", "b6"], "حالة 2")
تأكد_يساوي(ف("summer code orange light"), ["s6", "o6", "l5", "c4"], "حالة 3")
تأكد_يساوي(ف("cloud market yellow tent river summer the banana"), ["y6", "t4", "s6", "r5", "m6", "c5", "b6"], "حالة 4")
تأكد_يساوي(ف("stone yellow apple lazy pencil planet planet the"), ["y6", "s5", "p6", "p6", "p6", "l4", "a5"], "حالة 5")

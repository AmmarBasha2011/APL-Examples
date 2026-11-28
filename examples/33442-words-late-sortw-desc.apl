# مثال 33442 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي
# words filter late, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/33442-words-late-sortw-desc.apl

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
    لو w[0] >= "m":
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop eye garden"), [], "حالة 2")
تأكد_يساوي(ف("over light star fox radar"), ["eorv", "arst", "aadrr"], "حالة 3")
تأكد_يساوي(ف("lazy code apple river ocean orange kayak silver"), ["eirrv", "eilrsv", "aegnor", "aceno"], "حالة 4")
تأكد_يساوي(ف("silver code data yellow market eye code"), ["ellowy", "eilrsv", "aekmrt"], "حالة 5")

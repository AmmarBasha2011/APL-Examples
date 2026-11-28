# مثال 31649 — جملة: ناخد الكلمات المتماثلة، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي
# words filter pal, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/31649-words-pal-sortw-desc.apl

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
    لو w == w[::-1]:
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana window"), [], "حالة 2")
تأكد_يساوي(ف("window kayak planet bridge jumps purple"), ["aakky"], "حالة 3")
تأكد_يساوي(ف("eye tree window planet moon"), ["eey"], "حالة 4")
تأكد_يساوي(ف("the silver purple tent bridge fox"), [], "حالة 5")

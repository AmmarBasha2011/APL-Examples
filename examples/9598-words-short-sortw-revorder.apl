# مثال 9598 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب
# words filter short, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/9598-words-short-sortw-revorder.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item loop"), ["loop", "eimt"], "حالة 2")
تأكد_يساوي(ف("star planet eye eye star"), ["arst", "eey", "eey", "arst"], "حالة 3")
تأكد_يساوي(ف("brown garden purple code forest pencil"), ["cdeo", "bnorw"], "حالة 4")
تأكد_يساوي(ف("summer kayak tent dog banana quick"), ["cikqu", "dgo", "entt", "aakky"], "حالة 5")

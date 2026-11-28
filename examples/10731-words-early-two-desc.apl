# مثال 10731 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي
# words filter early, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/10731-words-early-two-desc.apl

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
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light"), ["li"], "حالة 2")
تأكد_يساوي(ف("summer data tree list data"), ["li", "da", "da"], "حالة 3")
تأكد_يساوي(ف("level list radar quick forest stone summer purple"), ["li", "le", "fo"], "حالة 4")
تأكد_يساوي(ف("code cloud over radar market moon jumps stone"), ["ju", "co", "cl"], "حالة 5")

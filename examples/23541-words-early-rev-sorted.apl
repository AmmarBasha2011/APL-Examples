# مثال 23541 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي
# words filter early, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/23541-words-early-rev-sorted.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("planet noon"), [], "حالة 2")
تأكد_يساوي(ف("fox window forest radar noon tent"), ["tserof", "xof"], "حالة 3")
تأكد_يساوي(ف("apple yellow light summer tent summer"), ["elppa", "thgil"], "حالة 4")
تأكد_يساوي(ف("window light bridge purple orange brown purple pencil"), ["egdirb", "nworb", "thgil"], "حالة 5")

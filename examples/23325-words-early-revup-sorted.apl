# مثال 23325 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي
# words filter early, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/23325-words-early-revup-sorted.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level noon lazy"), ["LEVEL", "YZAL"], "حالة 2")
تأكد_يساوي(ف("item tree silver night code item"), ["EDOC", "METI", "METI"], "حالة 3")
تأكد_يساوي(ف("over fox stone apple tree dog"), ["ELPPA", "GOD", "XOF"], "حالة 4")
تأكد_يساوي(ف("banana tree ocean item dog quick"), ["ANANAB", "GOD", "METI"], "حالة 5")

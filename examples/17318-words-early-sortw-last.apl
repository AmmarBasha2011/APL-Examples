# مثال 17318 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق حروف الكلمة مرتبة، ونطلع آخر عنصر
# words filter early, map sortw, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/17318-words-early-sortw-last.apl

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
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("loop bridge tree"), "bdegir", "حالة 2")
تأكد_يساوي(ف("star dog garden quick garden purple"), "adegnr", "حالة 3")
تأكد_يساوي(ف("orange eye radar orange silver tent quick cloud"), "cdlou", "حالة 4")
تأكد_يساوي(ف("kayak tent jumps moon silver bridge star yellow"), "bdegir", "حالة 5")

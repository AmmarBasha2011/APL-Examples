# مثال 26926 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق عكس الكلمة، ونطلع عكس الترتيب
# words filter early, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/26926-words-early-rev-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye"), ["eye"], "حالة 2")
تأكد_يساوي(ف("winter list winter garden apple light"), ["thgil", "elppa", "nedrag", "tsil"], "حالة 3")
تأكد_يساوي(ف("night quick lazy data jumps moon level"), ["level", "spmuj", "atad", "yzal"], "حالة 4")
تأكد_يساوي(ف("forest brown river bridge jumps data brown"), ["nworb", "atad", "spmuj", "egdirb", "nworb", "tserof"], "حالة 5")

# مثال 30316 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق عكس الكلمة، ونطلع عكس الترتيب
# words filter long, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30316-words-long-rev-revorder.apl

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
    لو طول(w) > 4:
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level loop river"), ["revir", "level"], "حالة 2")
تأكد_يساوي(ف("level garden over data"), ["nedrag", "level"], "حالة 3")
تأكد_يساوي(ف("winter dog cloud brown orange bridge lazy item"), ["egdirb", "egnaro", "nworb", "duolc", "retniw"], "حالة 4")
تأكد_يساوي(ف("data garden apple river apple orange yellow"), ["wolley", "egnaro", "elppa", "revir", "elppa", "nedrag"], "حالة 5")

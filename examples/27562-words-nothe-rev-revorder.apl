# مثال 27562 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع عكس الترتيب
# words filter nothe, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/27562-words-nothe-rev-revorder.apl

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
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the"), [], "حالة 2")
تأكد_يساوي(ف("fox jumps dog quick"), ["kciuq", "god", "spmuj", "xof"], "حالة 3")
تأكد_يساوي(ف("winter list tree planet dog"), ["god", "tenalp", "eert", "tsil", "retniw"], "حالة 4")
تأكد_يساوي(ف("yellow brown banana fox ocean noon"), ["noon", "naeco", "xof", "ananab", "nworb", "wolley"], "حالة 5")

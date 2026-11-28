# مثال 45869 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع عكس الترتيب
# words filter nothe, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/45869-words-nothe-upper-revorder.apl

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
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("silver noon noon"), ["NOON", "NOON", "SILVER"], "حالة 2")
تأكد_يساوي(ف("data garden the quick data eye"), ["EYE", "DATA", "QUICK", "GARDEN", "DATA"], "حالة 3")
تأكد_يساوي(ف("fox loop loop eye moon forest window quick"), ["QUICK", "WINDOW", "FOREST", "MOON", "EYE", "LOOP", "LOOP", "FOX"], "حالة 4")
تأكد_يساوي(ف("noon level tent winter forest code"), ["CODE", "FOREST", "WINTER", "TENT", "LEVEL", "NOON"], "حالة 5")

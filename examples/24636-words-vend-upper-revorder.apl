# مثال 24636 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق التحويل لكبير، ونطلع عكس الترتيب
# words filter vend, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/24636-words-vend-upper-revorder.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud"), [], "حالة 2")
تأكد_يساوي(ف("market cloud river radar winter dog"), [], "حالة 3")
تأكد_يساوي(ف("data eye moon market moon loop"), ["EYE", "DATA"], "حالة 4")
تأكد_يساوي(ف("tent list list eye rocket radar river code code"), ["CODE", "CODE", "EYE"], "حالة 5")

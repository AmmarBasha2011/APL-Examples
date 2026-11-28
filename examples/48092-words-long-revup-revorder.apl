# مثال 48092 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب
# words filter long, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/48092-words-long-revup-revorder.apl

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
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("lazy moon"), [], "حالة 2")
تأكد_يساوي(ف("list pencil fox forest the data"), ["TSEROF", "LICNEP"], "حالة 3")
تأكد_يساوي(ف("dog cloud noon radar tree"), ["RADAR", "DUOLC"], "حالة 4")
تأكد_يساوي(ف("list jumps moon orange tree orange market quick forest"), ["TSEROF", "KCIUQ", "TEKRAM", "EGNARO", "EGNARO", "SPMUJ"], "حالة 5")

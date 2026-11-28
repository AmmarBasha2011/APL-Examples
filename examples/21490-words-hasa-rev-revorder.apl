# مثال 21490 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق عكس الكلمة، ونطلع عكس الترتيب
# words filter hasa, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/21490-words-hasa-rev-revorder.apl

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
    لو "a" في w:
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("code kayak over"), ["kayak"], "حالة 2")
تأكد_يساوي(ف("yellow market stone dog"), ["tekram"], "حالة 3")
تأكد_يساوي(ف("summer market data forest stone item"), ["atad", "tekram"], "حالة 4")
تأكد_يساوي(ف("radar the dog orange forest radar level rocket noon"), ["radar", "egnaro", "radar"], "حالة 5")

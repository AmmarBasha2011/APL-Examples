# مثال 30307 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي
# words filter hasa, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30307-words-hasa-sortw-sorted.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge cloud garden"), ["adegnr"], "حالة 2")
تأكد_يساوي(ف("market market dog yellow loop"), ["aekmrt", "aekmrt"], "حالة 3")
تأكد_يساوي(ف("winter rocket code river planet window"), ["aelnpt"], "حالة 4")
تأكد_يساوي(ف("list bridge market silver stone banana loop"), ["aaabnn", "aekmrt"], "حالة 5")

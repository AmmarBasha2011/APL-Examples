# مثال 16884 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي
# words filter hasa, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/16884-words-hasa-tail-sorted.apl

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
      r.أضف(w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("list lazy lazy"), ["azy", "azy"], "حالة 2")
تأكد_يساوي(ف("tree tree jumps quick banana lazy"), ["anana", "azy"], "حالة 3")
تأكد_يساوي(ف("pencil yellow planet summer stone market eye"), ["arket", "lanet"], "حالة 4")
تأكد_يساوي(ف("fox list pencil ocean star apple market"), ["arket", "cean", "pple", "tar"], "حالة 5")

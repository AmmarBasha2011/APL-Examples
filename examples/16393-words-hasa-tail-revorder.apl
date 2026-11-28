# مثال 16393 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب
# words filter hasa, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/16393-words-hasa-tail-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("star moon banana"), ["anana", "tar"], "حالة 2")
تأكد_يساوي(ف("list light river item tree data"), ["ata"], "حالة 3")
تأكد_يساوي(ف("jumps light night level river purple radar jumps"), ["adar"], "حالة 4")
تأكد_يساوي(ف("winter kayak pencil tent star market"), ["arket", "tar", "ayak"], "حالة 5")

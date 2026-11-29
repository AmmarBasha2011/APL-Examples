# مثال 83928 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي
# words filter hasa, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/83928-words-hasa-rev-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("quick loop"), [], "حالة 2")
تأكد_يساوي(ف("fox eye over market"), ["tekram"], "حالة 3")
تأكد_يساوي(ف("yellow brown forest stone noon the fox"), [], "حالة 4")
تأكد_يساوي(ف("item radar data bridge stone planet level apple winter"), ["tenalp", "radar", "elppa", "atad"], "حالة 5")

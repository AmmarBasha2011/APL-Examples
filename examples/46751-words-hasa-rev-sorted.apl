# مثال 46751 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي
# words filter hasa, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/46751-words-hasa-rev-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("list pencil river"), [], "حالة 2")
تأكد_يساوي(ف("purple purple tent dog"), [], "حالة 3")
تأكد_يساوي(ف("item noon planet orange summer ocean star"), ["egnaro", "naeco", "rats", "tenalp"], "حالة 4")
تأكد_يساوي(ف("stone yellow radar ocean list bridge item"), ["naeco", "radar"], "حالة 5")

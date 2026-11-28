# مثال 13165 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة
# words filter hasa, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/13165-words-hasa-sortw-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple"), "aelpp", "حالة 2")
تأكد_يساوي(ف("tree kayak night brown level"), "aakky", "حالة 3")
تأكد_يساوي(ف("market forest rocket quick over window"), "aekmrt", "حالة 4")
تأكد_يساوي(ف("brown lazy orange tree eye rocket tree night"), "alyz aegnor", "حالة 5")

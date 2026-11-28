# مثال 25079 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب
# words filter late, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/25079-words-late-sortw-revorder.apl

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
    لو w[0] >= "m":
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent summer"), ["emmrsu", "entt"], "حالة 2")
تأكد_يساوي(ف("market lazy list item"), ["aekmrt"], "حالة 3")
تأكد_يساوي(ف("pencil banana dog dog list orange data"), ["aegnor", "ceilnp"], "حالة 4")
تأكد_يساوي(ف("planet code banana apple planet data planet lazy"), ["aelnpt", "aelnpt", "aelnpt"], "حالة 5")

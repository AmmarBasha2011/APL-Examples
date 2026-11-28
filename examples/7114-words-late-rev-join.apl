# مثال 7114 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق عكس الكلمة، ونطلع الدمج بمسافة
# words filter late, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/7114-words-late-rev-join.apl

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
      r.أضف(w[::-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver banana winter"), "revlis retniw", "حالة 2")
تأكد_يساوي(ف("quick orange item code"), "kciuq egnaro", "حالة 3")
تأكد_يساوي(ف("yellow river lazy loop garden"), "wolley revir", "حالة 4")
تأكد_يساوي(ف("market night rocket star item over"), "tekram thgin tekcor rats revo", "حالة 5")

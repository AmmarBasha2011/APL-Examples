# مثال 28845 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع الدمج بمسافة
# words filter nothe, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28845-words-nothe-rev-join.apl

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
    لو w != "the":
      r.أضف(w[::-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("kayak"), "kayak", "حالة 2")
تأكد_يساوي(ف("noon apple star eye jumps planet"), "noon elppa rats eye spmuj tenalp", "حالة 3")
تأكد_يساوي(ف("code loop orange jumps rocket"), "edoc pool egnaro spmuj tekcor", "حالة 4")
تأكد_يساوي(ف("window radar purple rocket jumps yellow level"), "wodniw radar elprup tekcor spmuj wolley level", "حالة 5")

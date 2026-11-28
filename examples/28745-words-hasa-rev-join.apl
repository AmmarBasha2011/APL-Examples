# مثال 28745 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق عكس الكلمة، ونطلع الدمج بمسافة
# words filter hasa, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28745-words-hasa-rev-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list summer summer"), "", "حالة 2")
تأكد_يساوي(ف("kayak silver window purple forest night"), "kayak", "حالة 3")
تأكد_يساوي(ف("noon moon tree forest light quick code"), "", "حالة 4")
تأكد_يساوي(ف("ocean kayak night lazy moon market tent"), "naeco kayak yzal tekram", "حالة 5")

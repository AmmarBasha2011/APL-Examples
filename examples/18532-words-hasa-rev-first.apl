# مثال 18532 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق عكس الكلمة، ونطلع أول عنصر
# words filter hasa, map rev, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18532-words-hasa-rev-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange item light"), "egnaro", "حالة 2")
تأكد_يساوي(ف("river moon apple brown fox rocket"), "elppa", "حالة 3")
تأكد_يساوي(ف("bridge jumps over planet night night star star"), "tenalp", "حالة 4")
تأكد_يساوي(ف("star fox bridge quick item summer"), "rats", "حالة 5")

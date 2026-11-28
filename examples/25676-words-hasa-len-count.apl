# مثال 25676 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق طول الكلمة كنص، ونطلع العدد
# words filter hasa, map len, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/25676-words-hasa-len-count.apl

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
      r.أضف(str(طول(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("over brown eye"), 0, "حالة 2")
تأكد_يساوي(ف("night loop pencil orange ocean garden"), 3, "حالة 3")
تأكد_يساوي(ف("tree cloud winter noon yellow fox"), 0, "حالة 4")
تأكد_يساوي(ف("stone tent winter noon banana planet night"), 2, "حالة 5")

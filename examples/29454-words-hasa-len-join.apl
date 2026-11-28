# مثال 29454 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق طول الكلمة كنص، ونطلع الدمج بمسافة
# words filter hasa, map len, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/29454-words-hasa-len-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tent code quick"), "", "حالة 2")
تأكد_يساوي(ف("forest summer tent market fox over"), "6", "حالة 3")
تأكد_يساوي(ف("radar dog lazy river lazy cloud star moon"), "5 4 4 4", "حالة 4")
تأكد_يساوي(ف("garden silver forest radar level fox banana"), "6 5 6", "حالة 5")

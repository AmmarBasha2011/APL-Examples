# مثال 38988 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة
# words filter manyv, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/38988-words-manyv-revup-join.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("noon radar"), "NOON RADAR", "حالة 2")
تأكد_يساوي(ف("list apple silver summer"), "ELPPA REVLIS REMMUS", "حالة 3")
تأكد_يساوي(ف("cloud item garden brown night rocket light list"), "DUOLC METI NEDRAG TEKCOR", "حالة 4")
تأكد_يساوي(ف("rocket list silver jumps garden kayak"), "TEKCOR REVLIS NEDRAG KAYAK", "حالة 5")

# مثال 12102 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة
# words filter hasoo, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/12102-words-hasoo-sortw-join.apl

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
    لو any([w[i] == w[i + 1] لكل i في range(طول(w) - 1)]):
      r.أضف("".ضم(sorted(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("eye jumps"), "", "حالة 2")
تأكد_يساوي(ف("the eye pencil yellow noon"), "ellowy nnoo", "حالة 3")
تأكد_يساوي(ف("item planet loop radar apple list window"), "loop aelpp", "حالة 4")
تأكد_يساوي(ف("banana kayak tent light tent garden loop kayak"), "loop", "حالة 5")

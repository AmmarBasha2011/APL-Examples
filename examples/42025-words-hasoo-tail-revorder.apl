# مثال 42025 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب
# words filter hasoo, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/42025-words-hasoo-tail-revorder.apl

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
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple window purple"), ["pple"], "حالة 2")
تأكد_يساوي(ف("stone stone list over rocket"), [], "حالة 3")
تأكد_يساوي(ف("apple forest jumps market stone rocket"), ["pple"], "حالة 4")
تأكد_يساوي(ف("cloud apple rocket planet summer eye night"), ["ummer", "pple"], "حالة 5")

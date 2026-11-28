# مثال 40913 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق تكرار الكلمة، ونطلع عكس الترتيب
# words filter hasoo, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/40913-words-hasoo-twice-revorder.apl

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
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden"), [], "حالة 2")
تأكد_يساوي(ف("forest garden apple kayak quick"), ["appleapple"], "حالة 3")
تأكد_يساوي(ف("rocket planet window the banana banana radar light"), [], "حالة 4")
تأكد_يساوي(ف("tent cloud code bridge silver yellow code"), ["yellowyellow"], "حالة 5")

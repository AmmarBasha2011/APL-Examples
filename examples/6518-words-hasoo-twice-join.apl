# مثال 6518 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة
# words filter hasoo, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6518-words-hasoo-twice-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("river kayak yellow"), "yellowyellow", "حالة 2")
تأكد_يساوي(ف("lazy tent jumps ocean"), "", "حالة 3")
تأكد_يساوي(ف("over data brown tree stone pencil garden tent"), "treetree", "حالة 4")
تأكد_يساوي(ف("light loop garden item radar over item"), "looploop", "حالة 5")

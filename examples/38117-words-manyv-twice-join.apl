# مثال 38117 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة
# words filter manyv, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/38117-words-manyv-twice-join.apl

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
      r.أضف(w + w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star"), "", "حالة 2")
تأكد_يساوي(ف("tree pencil jumps fox eye radar"), "treetree pencilpencil eyeeye radarradar", "حالة 3")
تأكد_يساوي(ف("kayak brown the garden window"), "kayakkayak gardengarden windowwindow", "حالة 4")
تأكد_يساوي(ف("bridge kayak list quick winter jumps"), "bridgebridge kayakkayak quickquick winterwinter", "حالة 5")

# مثال 39570 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق حروف الكلمة مرتبة، ونطلع آخر عنصر
# words filter hasoo, map sortw, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/39570-words-hasoo-sortw-last.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light pencil market"), "", "حالة 2")
تأكد_يساوي(ف("fox level banana window orange"), "", "حالة 3")
تأكد_يساوي(ف("forest jumps lazy loop rocket lazy"), "loop", "حالة 4")
تأكد_يساوي(ف("forest forest river summer noon yellow tree"), "eert", "حالة 5")

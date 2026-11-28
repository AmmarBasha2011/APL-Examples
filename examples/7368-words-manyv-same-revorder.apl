# مثال 7368 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة كما هي، ونطلع عكس الترتيب
# words filter manyv, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/7368-words-manyv-same-revorder.apl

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
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak night"), ["kayak"], "حالة 2")
تأكد_يساوي(ف("garden code dog banana"), ["banana", "code", "garden"], "حالة 3")
تأكد_يساوي(ف("apple brown jumps item jumps kayak light lazy"), ["kayak", "item", "apple"], "حالة 4")
تأكد_يساوي(ف("pencil loop rocket forest data forest moon banana orange"), ["orange", "banana", "moon", "forest", "data", "forest", "rocket", "loop", "pencil"], "حالة 5")

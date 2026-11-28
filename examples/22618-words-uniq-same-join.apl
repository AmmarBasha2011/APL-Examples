# مثال 22618 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة
# words filter uniq, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/22618-words-uniq-same-join.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("loop star"), "star", "حالة 2")
تأكد_يساوي(ف("jumps forest bridge item apple pencil"), "jumps forest bridge item pencil", "حالة 3")
تأكد_يساوي(ف("level list tree level winter night"), "list winter night", "حالة 4")
تأكد_يساوي(ف("light night eye forest forest bridge code dog"), "light night forest forest bridge code dog", "حالة 5")

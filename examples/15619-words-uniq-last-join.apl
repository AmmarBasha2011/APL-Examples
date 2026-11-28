# مثال 15619 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق آخر حرف، ونطلع الدمج بمسافة
# words filter uniq, map last, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/15619-words-uniq-last-join.apl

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
      r.أضف(w[-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star"), "r", "حالة 2")
تأكد_يساوي(ف("list river level light"), "t t", "حالة 3")
تأكد_يساوي(ف("data summer quick summer river ocean dog fox"), "k n g x", "حالة 4")
تأكد_يساوي(ف("tree forest forest river forest dog list banana"), "t t t g t", "حالة 5")

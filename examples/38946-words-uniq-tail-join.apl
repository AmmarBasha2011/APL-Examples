# مثال 38946 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة
# words filter uniq, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/38946-words-uniq-tail-join.apl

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
      r.أضف(w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("purple ocean"), "cean", "حالة 2")
تأكد_يساوي(ف("radar jumps forest orange"), "umps orest range", "حالة 3")
تأكد_يساوي(ف("river list rocket noon data tent night"), "ist ocket ight", "حالة 4")
تأكد_يساوي(ف("star rocket level level kayak purple cloud bridge"), "tar ocket loud ridge", "حالة 5")

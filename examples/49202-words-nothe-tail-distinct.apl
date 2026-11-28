# مثال 49202 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع عدد المختلف
# words filter nothe, map tail, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/49202-words-nothe-tail-distinct.apl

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
    لو w != "the":
      r.أضف(w[1:])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("garden"), 1, "حالة 2")
تأكد_يساوي(ف("brown light level tent lazy"), 5, "حالة 3")
تأكد_يساوي(ف("jumps noon light summer light"), 4, "حالة 4")
تأكد_يساوي(ف("rocket silver lazy star winter loop eye item"), 8, "حالة 5")

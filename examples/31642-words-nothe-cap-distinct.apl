# مثال 31642 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع عدد المختلف
# words filter nothe, map cap, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/31642-words-nothe-cap-distinct.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("cloud silver"), 2, "حالة 2")
تأكد_يساوي(ف("banana brown cloud star"), 4, "حالة 3")
تأكد_يساوي(ف("jumps list bridge window item the lazy star"), 7, "حالة 4")
تأكد_يساوي(ف("tree quick eye summer planet loop dog"), 7, "حالة 5")

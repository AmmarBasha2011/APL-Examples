# مثال 14153 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع الحروف الأولى مدموجة
# words filter nothe, map twice, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/14153-words-nothe-twice-initials.apl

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
      r.أضف(w + w)
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter tent item"), "wti", "حالة 2")
تأكد_يساوي(ف("moon level bridge garden"), "mlbg", "حالة 3")
تأكد_يساوي(ف("garden night stone the tree dog garden bridge"), "gnstdgb", "حالة 4")
تأكد_يساوي(ف("orange loop yellow tent eye lazy"), "olytel", "حالة 5")

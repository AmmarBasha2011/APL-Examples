# مثال 15366 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع الحروف الأولى مدموجة
# words filter uniq, map twice, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/15366-words-uniq-twice-initials.apl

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
      r.أضف(w + w)
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code garden jumps"), "cgj", "حالة 2")
تأكد_يساوي(ف("tent loop jumps over noon over"), "joo", "حالة 3")
تأكد_يساوي(ف("rocket item eye tree pencil lazy"), "ripl", "حالة 4")
تأكد_يساوي(ف("bridge lazy winter planet yellow river silver orange"), "blwpso", "حالة 5")

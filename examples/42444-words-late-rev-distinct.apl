# مثال 42444 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق عكس الكلمة، ونطلع عدد المختلف
# words filter late, map rev, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/42444-words-late-rev-distinct.apl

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
    لو w[0] >= "m":
      r.أضف(w[::-1])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("radar noon tent"), 3, "حالة 2")
تأكد_يساوي(ف("kayak dog silver over market"), 3, "حالة 3")
تأكد_يساوي(ف("night rocket jumps code item rocket moon moon"), 3, "حالة 4")
تأكد_يساوي(ف("rocket kayak yellow moon apple night quick cloud lazy"), 5, "حالة 5")

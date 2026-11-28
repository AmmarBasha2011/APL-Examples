# مثال 43634 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع الحروف الأولى مدموجة
# words filter vstart, map tail, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/43634-words-vstart-tail-initials.apl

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
    لو w[0] في "aeiou":
      r.أضف(w[1:])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox"), "", "حالة 2")
تأكد_يساوي(ف("moon star dog garden bridge"), "", "حالة 3")
تأكد_يساوي(ف("tree fox radar ocean noon apple orange moon"), "cpr", "حالة 4")
تأكد_يساوي(ف("banana bridge lazy winter apple ocean code"), "pc", "حالة 5")

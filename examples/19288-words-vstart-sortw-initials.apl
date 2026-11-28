# مثال 19288 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع الحروف الأولى مدموجة
# words filter vstart, map sortw, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/19288-words-vstart-sortw-initials.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket window purple"), "", "حالة 2")
تأكد_يساوي(ف("eye fox market radar light"), "e", "حالة 3")
تأكد_يساوي(ف("apple planet fox list cloud rocket quick river"), "a", "حالة 4")
تأكد_يساوي(ف("bridge jumps cloud yellow rocket yellow item loop"), "e", "حالة 5")

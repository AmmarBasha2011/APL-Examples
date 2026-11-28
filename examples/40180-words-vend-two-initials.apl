# مثال 40180 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرفين، ونطلع الحروف الأولى مدموجة
# words filter vend, map two, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/40180-words-vend-two-initials.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[:2])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code river"), "c", "حالة 2")
تأكد_يساوي(ف("planet item window star star"), "", "حالة 3")
تأكد_يساوي(ف("orange tent summer the list winter moon"), "ot", "حالة 4")
تأكد_يساوي(ف("planet tent tree light item silver jumps lazy light"), "t", "حالة 5")

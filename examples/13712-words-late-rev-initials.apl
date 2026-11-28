# مثال 13712 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق عكس الكلمة، ونطلع الحروف الأولى مدموجة
# words filter late, map rev, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/13712-words-late-rev-initials.apl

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
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night summer yellow"), "trw", "حالة 2")
تأكد_يساوي(ف("garden garden market orange"), "te", "حالة 3")
تأكد_يساوي(ف("loop summer radar fox lazy bridge code star"), "rrr", "حالة 4")
تأكد_يساوي(ف("dog jumps rocket level fox ocean"), "tn", "حالة 5")

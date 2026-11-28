# مثال 29509 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرفين، ونطلع الحروف الأولى مدموجة
# words filter uniq, map two, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/29509-words-uniq-two-initials.apl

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
      r.أضف(w[:2])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code night garden"), "cng", "حالة 2")
تأكد_يساوي(ف("dog stone list brown"), "dslb", "حالة 3")
تأكد_يساوي(ف("the market tree rocket over stone"), "tmros", "حالة 4")
تأكد_يساوي(ف("lazy quick the tree data silver window yellow"), "lqts", "حالة 5")

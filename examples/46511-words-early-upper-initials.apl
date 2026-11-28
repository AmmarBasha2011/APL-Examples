# مثال 46511 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع الحروف الأولى مدموجة
# words filter early, map upper, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/46511-words-early-upper-initials.apl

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
    لو w[0] < "m":
      r.أضف(w.علوي())
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver code"), "C", "حالة 2")
تأكد_يساوي(ف("kayak forest brown jumps noon"), "KFBJ", "حالة 3")
تأكد_يساوي(ف("lazy bridge garden brown quick market bridge river"), "LBGBB", "حالة 4")
تأكد_يساوي(ف("ocean rocket radar orange planet rocket"), "", "حالة 5")

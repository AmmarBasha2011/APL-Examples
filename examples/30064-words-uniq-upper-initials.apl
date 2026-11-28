# مثال 30064 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع الحروف الأولى مدموجة
# words filter uniq, map upper, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30064-words-uniq-upper-initials.apl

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
      r.أضف(w.علوي())
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest rocket"), "FR", "حالة 2")
تأكد_يساوي(ف("bridge radar forest light"), "BFL", "حالة 3")
تأكد_يساوي(ف("quick rocket forest jumps data rocket star orange"), "QRFJRSO", "حالة 4")
تأكد_يساوي(ف("window star pencil brown river level code lazy"), "SPBCL", "حالة 5")

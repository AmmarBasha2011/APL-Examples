# مثال 35915 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق العكس بحروف كبيرة، ونطلع الحروف الأولى مدموجة
# words filter uniq, map revup, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/35915-words-uniq-revup-initials.apl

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
      r.أضف(w[::-1].علوي())
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple fox bridge"), "XE", "حالة 2")
تأكد_يساوي(ف("code winter cloud tree quick"), "ERDK", "حالة 3")
تأكد_يساوي(ف("window kayak fox ocean purple jumps light purple"), "XNST", "حالة 4")
تأكد_يساوي(ف("light quick item river window star loop silver"), "TKMRR", "حالة 5")

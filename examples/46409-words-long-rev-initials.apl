# مثال 46409 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق عكس الكلمة، ونطلع الحروف الأولى مدموجة
# words filter long, map rev, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/46409-words-long-rev-initials.apl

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
    لو طول(w) > 3:
      r.أضف(w[::-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night"), "t", "حالة 2")
تأكد_يساوي(ف("kayak cloud stone river"), "kder", "حالة 3")
تأكد_يساوي(ف("stone winter moon level yellow cloud radar summer"), "ernlwdrr", "حالة 4")
تأكد_يساوي(ف("quick list eye quick radar window level"), "ktkrwl", "حالة 5")

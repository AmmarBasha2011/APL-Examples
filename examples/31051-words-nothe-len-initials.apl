# مثال 31051 — جملة: ناخد الكلمات غير the، نطبّق طول الكلمة كنص، ونطلع الحروف الأولى مدموجة
# words filter nothe, map len, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/31051-words-nothe-len-initials.apl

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
    لو w != "the":
      r.أضف(str(طول(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("bridge"), "6", "حالة 2")
تأكد_يساوي(ف("market dog level bridge kayak banana"), "635656", "حالة 3")
تأكد_يساوي(ف("level winter river orange summer rocket moon"), "5656664", "حالة 4")
تأكد_يساوي(ف("item orange tent purple stone purple ocean"), "4646565", "حالة 5")

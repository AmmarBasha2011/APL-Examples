# مثال 48349 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق طول الكلمة كنص، ونطلع الحروف الأولى مدموجة
# words filter early, map len, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/48349-words-early-len-initials.apl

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
      r.أضف(str(طول(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light data loop"), "544", "حالة 2")
تأكد_يساوي(ف("banana rocket dog window"), "63", "حالة 3")
تأكد_يساوي(ف("dog window stone loop garden item moon purple"), "3464", "حالة 4")
تأكد_يساوي(ف("planet code quick summer radar window dog river"), "43", "حالة 5")

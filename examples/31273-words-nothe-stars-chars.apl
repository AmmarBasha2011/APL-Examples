# مثال 31273 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع مجموع الأطوال
# words filter nothe, map stars, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/31273-words-nothe-stars-chars.apl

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
      r.أضف("*" + w + "*")
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("jumps"), 7, "حالة 2")
تأكد_يساوي(ف("light market the code noon"), 27, "حالة 3")
تأكد_يساوي(ف("pencil the window winter moon pencil banana"), 46, "حالة 4")
تأكد_يساوي(ف("tree jumps noon over tree moon tent kayak"), 50, "حالة 5")

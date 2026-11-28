# مثال 48699 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع مجموع الأطوال
# words filter nothe, map cap, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/48699-words-nothe-cap-chars.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("code jumps"), 9, "حالة 2")
تأكد_يساوي(ف("fox jumps the summer list"), 18, "حالة 3")
تأكد_يساوي(ف("winter jumps level moon jumps forest"), 31, "حالة 4")
تأكد_يساوي(ف("loop star noon pencil dog light apple bridge banana"), 43, "حالة 5")

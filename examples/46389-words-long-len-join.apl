# مثال 46389 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق طول الكلمة كنص، ونطلع الدمج بمسافة
# words filter long, map len, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/46389-words-long-len-join.apl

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
    لو طول(w) > 5:
      r.أضف(str(طول(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list banana"), "6", "حالة 2")
تأكد_يساوي(ف("item river quick pencil tree orange"), "6 6", "حالة 3")
تأكد_يساوي(ف("brown radar quick data planet forest pencil tree"), "6 6 6", "حالة 4")
تأكد_يساوي(ف("code dog radar night stone over item forest market"), "6 6", "حالة 5")

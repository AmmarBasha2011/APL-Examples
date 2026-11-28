# مثال 41096 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق العكس بحروف كبيرة، ونطلع مجموع الأطوال
# words filter exact, map revup, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41096-words-exact-revup-chars.apl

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
    لو طول(w) == 6:
      r.أضف(w[::-1].علوي())
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("stone list"), 0, "حالة 2")
تأكد_يساوي(ف("data bridge orange eye bridge fox"), 18, "حالة 3")
تأكد_يساوي(ف("planet star river yellow window level kayak"), 18, "حالة 4")
تأكد_يساوي(ف("stone loop brown over light garden bridge cloud"), 12, "حالة 5")

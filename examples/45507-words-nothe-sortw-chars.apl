# مثال 45507 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع مجموع الأطوال
# words filter nothe, map sortw, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/45507-words-nothe-sortw-chars.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("code bridge silver"), 16, "حالة 2")
تأكد_يساوي(ف("yellow lazy level dog"), 18, "حالة 3")
تأكد_يساوي(ف("data silver market brown code star lazy"), 33, "حالة 4")
تأكد_يساوي(ف("dog orange tree summer over window over"), 33, "حالة 5")

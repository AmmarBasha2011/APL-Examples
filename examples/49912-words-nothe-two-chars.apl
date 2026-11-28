# مثال 49912 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع مجموع الأطوال
# words filter nothe, map two, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/49912-words-nothe-two-chars.apl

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
      r.أضف(w[:2])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("stone eye bridge"), 6, "حالة 2")
تأكد_يساوي(ف("level winter purple orange cloud"), 10, "حالة 3")
تأكد_يساوي(ف("jumps quick tree quick cloud data item"), 14, "حالة 4")
تأكد_يساوي(ف("over loop summer item the loop pencil quick tent"), 16, "حالة 5")

# مثال 45042 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع مجموع الأطوال
# words filter nothe, map revup, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/45042-words-nothe-revup-chars.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("garden stone"), 11, "حالة 2")
تأكد_يساوي(ف("summer forest bridge jumps"), 23, "حالة 3")
تأكد_يساوي(ف("list quick stone brown tree yellow light"), 34, "حالة 4")
تأكد_يساوي(ف("radar forest stone garden brown dog noon cloud"), 39, "حالة 5")

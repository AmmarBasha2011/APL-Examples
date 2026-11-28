# مثال 22497 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق التحويل لكبير، ونطلع مجموع الأطوال
# words filter vend, map upper, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/22497-words-vend-upper-chars.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w.علوي())
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("noon"), 0, "حالة 2")
تأكد_يساوي(ف("market stone forest stone light"), 10, "حالة 3")
تأكد_يساوي(ف("garden jumps apple dog rocket brown silver noon"), 5, "حالة 4")
تأكد_يساوي(ف("rocket kayak list orange dog yellow winter winter bridge"), 12, "حالة 5")

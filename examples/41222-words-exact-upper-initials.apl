# مثال 41222 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق التحويل لكبير، ونطلع الحروف الأولى مدموجة
# words filter exact, map upper, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41222-words-exact-upper-initials.apl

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
    لو طول(w) == 4:
      r.أضف(w.علوي())
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean code jumps"), "C", "حالة 2")
تأكد_يساوي(ف("forest market kayak moon noon"), "MN", "حالة 3")
تأكد_يساوي(ف("banana loop quick orange yellow"), "L", "حالة 4")
تأكد_يساوي(ف("silver apple market garden rocket banana stone item"), "I", "حالة 5")

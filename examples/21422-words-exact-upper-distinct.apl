# مثال 21422 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق التحويل لكبير، ونطلع عدد المختلف
# words filter exact, map upper, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/21422-words-exact-upper-distinct.apl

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
      r.أضف(w.علوي())
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("market jumps code"), 1, "حالة 2")
تأكد_يساوي(ف("winter night eye jumps"), 1, "حالة 3")
تأكد_يساوي(ف("banana lazy lazy planet bridge"), 3, "حالة 4")
تأكد_يساوي(ف("over winter purple over rocket jumps kayak brown kayak"), 3, "حالة 5")

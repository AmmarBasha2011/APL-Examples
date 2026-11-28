# مثال 47598 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق تكرار الكلمة، ونطلع مجموع الأطوال
# words filter exact, map twice, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/47598-words-exact-twice-chars.apl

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
    لو طول(w) == 5:
      r.أضف(w + w)
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("jumps ocean"), 20, "حالة 2")
تأكد_يساوي(ف("light window quick moon code stone"), 30, "حالة 3")
تأكد_يساوي(ف("dog tree light stone dog ocean data"), 30, "حالة 4")
تأكد_يساوي(ف("kayak bridge purple silver noon night kayak yellow tent"), 30, "حالة 5")

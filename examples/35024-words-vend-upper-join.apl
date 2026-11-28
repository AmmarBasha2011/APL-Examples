# مثال 35024 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق التحويل لكبير، ونطلع الدمج بمسافة
# words filter vend, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/35024-words-vend-upper-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog jumps"), "", "حالة 2")
تأكد_يساوي(ف("lazy market silver cloud"), "", "حالة 3")
تأكد_يساوي(ف("cloud pencil night apple over winter"), "APPLE", "حالة 4")
تأكد_يساوي(ف("kayak banana moon night cloud river moon code"), "BANANA CODE", "حالة 5")

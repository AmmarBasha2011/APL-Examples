# مثال 25853 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق التحويل لكبير، ونطلع الدمج بمسافة
# words filter vstart, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/25853-words-vstart-upper-join.apl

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
    لو w[0] في "aeiou":
      r.أضف(w.علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver banana"), "", "حالة 2")
تأكد_يساوي(ف("radar pencil river lazy list over"), "OVER", "حالة 3")
تأكد_يساوي(ف("planet tree dog planet rocket over tree"), "OVER", "حالة 4")
تأكد_يساوي(ف("winter bridge orange eye bridge night yellow"), "ORANGE EYE", "حالة 5")

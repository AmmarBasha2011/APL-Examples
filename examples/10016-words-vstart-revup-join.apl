# مثال 10016 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة
# words filter vstart, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/10016-words-vstart-revup-join.apl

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
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket level"), "", "حالة 2")
تأكد_يساوي(ف("window stone jumps lazy light"), "", "حالة 3")
تأكد_يساوي(ف("summer bridge summer apple cloud market forest quick"), "ELPPA", "حالة 4")
تأكد_يساوي(ف("ocean orange purple winter garden tree"), "NAECO EGNARO", "حالة 5")

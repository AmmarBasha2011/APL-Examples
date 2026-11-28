# مثال 6714 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق عكس الكلمة، ونطلع الدمج بمسافة
# words filter vstart, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6714-words-vstart-rev-join.apl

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
      r.أضف(w[::-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level rocket"), "", "حالة 2")
تأكد_يساوي(ف("rocket eye apple cloud"), "eye elppa", "حالة 3")
تأكد_يساوي(ف("light stone pencil cloud moon list tent garden"), "", "حالة 4")
تأكد_يساوي(ف("noon item rocket forest noon ocean banana planet"), "meti naeco", "حالة 5")

# مثال 14078 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرفين، ونطلع عكس الترتيب
# words filter vstart, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/14078-words-vstart-two-revorder.apl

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
      r.أضف(w[:2])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon"), [], "حالة 2")
تأكد_يساوي(ف("data ocean radar rocket"), ["oc"], "حالة 3")
تأكد_يساوي(ف("lazy data loop rocket winter light"), [], "حالة 4")
تأكد_يساوي(ف("kayak over tent cloud kayak jumps over planet"), ["ov", "ov"], "حالة 5")

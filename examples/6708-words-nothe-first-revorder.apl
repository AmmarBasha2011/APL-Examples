# مثال 6708 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع عكس الترتيب
# words filter nothe, map first, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6708-words-nothe-first-revorder.apl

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
      r.أضف(w[0])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("river"), ["r"], "حالة 2")
تأكد_يساوي(ف("jumps jumps lazy planet list bridge"), ["b", "l", "p", "l", "j", "j"], "حالة 3")
تأكد_يساوي(ف("lazy yellow bridge fox orange noon"), ["n", "o", "f", "b", "y", "l"], "حالة 4")
تأكد_يساوي(ف("jumps data bridge fox purple purple item"), ["i", "p", "p", "f", "b", "d", "j"], "حالة 5")

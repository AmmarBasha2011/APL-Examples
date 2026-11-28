# مثال 47369 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرف مع الطول، ونطلع عكس الترتيب
# words filter pal, map tag, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/47369-words-pal-tag-revorder.apl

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
    لو w == w[::-1]:
      r.أضف(w[0] + str(طول(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar purple"), ["r5"], "حالة 2")
تأكد_يساوي(ف("item cloud the winter moon summer"), [], "حالة 3")
تأكد_يساوي(ف("pencil lazy yellow summer orange"), [], "حالة 4")
تأكد_يساوي(ف("noon level brown eye banana eye quick light lazy"), ["e3", "e3", "l5", "n4"], "حالة 5")

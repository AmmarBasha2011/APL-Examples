# مثال 35102 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع عكس الترتيب
# words filter nothe, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/35102-words-nothe-two-revorder.apl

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
      r.أضف(w[:2])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("lazy"), ["la"], "حالة 2")
تأكد_يساوي(ف("summer market winter tent"), ["te", "wi", "ma", "su"], "حالة 3")
تأكد_يساوي(ف("light noon orange night ocean noon yellow"), ["ye", "no", "oc", "ni", "or", "no", "li"], "حالة 4")
تأكد_يساوي(ف("brown silver forest window cloud list dog"), ["do", "li", "cl", "wi", "fo", "si", "br"], "حالة 5")

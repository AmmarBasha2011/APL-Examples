# مثال 42778 — جملة: ناخد الكلمات غير the، نطبّق طول الكلمة كنص، ونطلع عدد المختلف
# words filter nothe, map len, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/42778-words-nothe-len-distinct.apl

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
      r.أضف(str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("summer kayak brown"), 2, "حالة 2")
تأكد_يساوي(ف("data quick star quick quick cloud"), 2, "حالة 3")
تأكد_يساوي(ف("orange tree lazy forest tent river"), 3, "حالة 4")
تأكد_يساوي(ف("jumps market level eye yellow code kayak star"), 4, "حالة 5")

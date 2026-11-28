# مثال 18807 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع عدد المختلف
# words filter nothe, map revup, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18807-words-nothe-revup-distinct.apl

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
      r.أضف(w[::-1].علوي())
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("cloud quick garden"), 3, "حالة 2")
تأكد_يساوي(ف("level cloud loop bridge code"), 5, "حالة 3")
تأكد_يساوي(ف("night eye summer river kayak item silver"), 7, "حالة 4")
تأكد_يساوي(ف("winter cloud stone river data yellow"), 6, "حالة 5")

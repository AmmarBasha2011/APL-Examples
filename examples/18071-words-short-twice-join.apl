# مثال 18071 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة
# words filter short, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18071-words-short-twice-join.apl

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
    لو طول(w) < 5:
      r.أضف(w + w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple tree radar"), "treetree", "حالة 2")
تأكد_يساوي(ف("code summer silver summer summer code"), "codecode codecode", "حالة 3")
تأكد_يساوي(ف("eye level silver ocean over eye radar"), "eyeeye overover eyeeye", "حالة 4")
تأكد_يساوي(ف("moon lazy star night orange kayak bridge"), "moonmoon lazylazy starstar", "حالة 5")

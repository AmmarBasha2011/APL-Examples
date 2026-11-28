# مثال 33836 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق تكرار الكلمة، ونطلع العدد
# words filter short, map twice, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/33836-words-short-twice-count.apl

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
    لو طول(w) < 6:
      r.أضف(w + w)
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("moon apple"), 2, "حالة 2")
تأكد_يساوي(ف("radar dog light loop"), 4, "حالة 3")
تأكد_يساوي(ف("apple cloud pencil orange moon noon"), 4, "حالة 4")
تأكد_يساوي(ف("tree orange rocket fox data fox purple apple over"), 6, "حالة 5")

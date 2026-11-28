# مثال 25405 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع العدد
# words filter uniq, map twice, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/25405-words-uniq-twice-count.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w + w)
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("level loop apple"), 0, "حالة 2")
تأكد_يساوي(ف("forest yellow market loop jumps"), 3, "حالة 3")
تأكد_يساوي(ف("data bridge window window summer bridge code the"), 4, "حالة 4")
تأكد_يساوي(ف("apple ocean purple night loop quick eye forest window"), 4, "حالة 5")

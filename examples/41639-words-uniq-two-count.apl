# مثال 41639 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرفين، ونطلع العدد
# words filter uniq, map two, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41639-words-uniq-two-count.apl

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
      r.أضف(w[:2])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("pencil star tent"), 2, "حالة 2")
تأكد_يساوي(ف("the cloud forest river stone summer"), 4, "حالة 3")
تأكد_يساوي(ف("summer silver orange lazy pencil tent star"), 5, "حالة 4")
تأكد_يساوي(ف("winter item eye banana forest forest planet"), 5, "حالة 5")

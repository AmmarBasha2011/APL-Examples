# مثال 15713 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرفين، ونطلع مجموع الأطوال
# words filter uniq, map two, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/15713-words-uniq-two-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("the forest"), 4, "حالة 2")
تأكد_يساوي(ف("banana banana silver winter pencil tent"), 6, "حالة 3")
تأكد_يساوي(ف("brown jumps cloud winter tent the the eye"), 12, "حالة 4")
تأكد_يساوي(ف("ocean kayak light lazy data fox apple"), 8, "حالة 5")

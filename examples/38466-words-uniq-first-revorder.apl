# مثال 38466 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرف، ونطلع عكس الترتيب
# words filter uniq, map first, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/38466-words-uniq-first-revorder.apl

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
      r.أضف(w[0])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown yellow"), ["b"], "حالة 2")
تأكد_يساوي(ف("noon lazy data bridge"), ["b", "l"], "حالة 3")
تأكد_يساوي(ف("kayak dog winter brown jumps winter noon code"), ["c", "w", "j", "b", "w", "d"], "حالة 4")
تأكد_يساوي(ف("brown winter star list banana purple radar"), ["l", "s", "w", "b"], "حالة 5")

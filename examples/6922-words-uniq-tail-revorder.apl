# مثال 6922 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب
# words filter uniq, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6922-words-uniq-tail-revorder.apl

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
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak garden"), ["arden"], "حالة 2")
تأكد_يساوي(ف("level apple data summer forest orange"), ["range", "orest"], "حالة 3")
تأكد_يساوي(ف("moon bridge list noon radar"), ["ist", "ridge"], "حالة 4")
تأكد_يساوي(ف("lazy bridge moon the stone tree tent garden moon"), ["arden", "tone", "he", "ridge", "azy"], "حالة 5")

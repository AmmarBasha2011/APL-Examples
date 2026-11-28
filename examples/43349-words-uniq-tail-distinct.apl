# مثال 43349 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بدون أول حرف، ونطلع عدد المختلف
# words filter uniq, map tail, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/43349-words-uniq-tail-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("rocket silver"), 2, "حالة 2")
تأكد_يساوي(ف("eye over jumps winter"), 3, "حالة 3")
تأكد_يساوي(ف("tree over tent orange window ocean noon brown"), 4, "حالة 4")
تأكد_يساوي(ف("eye ocean rocket eye jumps forest pencil"), 5, "حالة 5")

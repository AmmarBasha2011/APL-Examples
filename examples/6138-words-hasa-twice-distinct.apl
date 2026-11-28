# مثال 6138 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق تكرار الكلمة، ونطلع عدد المختلف
# words filter hasa, map twice, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6138-words-hasa-twice-distinct.apl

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
    لو "a" في w:
      r.أضف(w + w)
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("lazy"), 1, "حالة 2")
تأكد_يساوي(ف("item garden noon garden quick"), 1, "حالة 3")
تأكد_يساوي(ف("quick jumps planet brown tree dog dog pencil"), 1, "حالة 4")
تأكد_يساوي(ف("jumps tent orange noon night banana loop tree window"), 2, "حالة 5")

# مثال 18195 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق حروف الكلمة مرتبة، ونطلع عدد المختلف
# words filter hasa, map sortw, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18195-words-hasa-sortw-distinct.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("moon jumps noon"), 0, "حالة 2")
تأكد_يساوي(ف("silver moon moon forest"), 0, "حالة 3")
تأكد_يساوي(ف("yellow kayak pencil kayak market pencil over"), 2, "حالة 4")
تأكد_يساوي(ف("fox silver jumps quick loop stone radar"), 1, "حالة 5")

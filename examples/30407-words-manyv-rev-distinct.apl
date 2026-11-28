# مثال 30407 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق عكس الكلمة، ونطلع عدد المختلف
# words filter manyv, map rev, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30407-words-manyv-rev-distinct.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(w[::-1])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("noon garden"), 2, "حالة 2")
تأكد_يساوي(ف("stone over apple winter tent river"), 5, "حالة 3")
تأكد_يساوي(ف("winter light winter eye pencil kayak yellow stone"), 6, "حالة 4")
تأكد_يساوي(ف("ocean code stone the banana pencil ocean lazy kayak"), 6, "حالة 5")

# مثال 5895 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق تكرار الكلمة، ونطلع عكس الترتيب
# words filter manyv, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/5895-words-manyv-twice-revorder.apl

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
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("star"), [], "حالة 2")
تأكد_يساوي(ف("summer fox kayak the"), ["kayakkayak", "summersummer"], "حالة 3")
تأكد_يساوي(ف("item list list orange ocean"), ["oceanocean", "orangeorange", "itemitem"], "حالة 4")
تأكد_يساوي(ف("orange fox tree over quick pencil"), ["pencilpencil", "quickquick", "overover", "treetree", "orangeorange"], "حالة 5")

# مثال 8698 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق العكس بحروف كبيرة، ونطلع أقصر عنصر
# words filter hasa, map revup, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/8698-words-hasa-revup-shortest.apl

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
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog"), "", "حالة 2")
تأكد_يساوي(ف("stone radar data loop light brown"), "ATAD", "حالة 3")
تأكد_يساوي(ف("star star eye light tree banana rocket planet"), "RATS", "حالة 4")
تأكد_يساوي(ف("brown jumps pencil quick winter eye apple market"), "ELPPA", "حالة 5")

# مثال 12445 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق العكس بحروف كبيرة، ونطلع أقصر عنصر
# words filter uniq, map revup, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/12445-words-uniq-revup-shortest.apl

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
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden ocean"), "NAECO", "حالة 2")
تأكد_يساوي(ف("eye level item moon kayak market"), "METI", "حالة 3")
تأكد_يساوي(ف("rocket radar light planet forest"), "THGIL", "حالة 4")
تأكد_يساوي(ف("over river item the noon star yellow"), "EHT", "حالة 5")

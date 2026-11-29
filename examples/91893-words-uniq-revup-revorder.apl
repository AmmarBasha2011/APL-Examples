# مثال 91893 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب
# words filter uniq, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/91893-words-uniq-revup-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("river kayak ocean"), ["NAECO"], "حالة 2")
تأكد_يساوي(ف("loop moon ocean moon orange"), ["EGNARO", "NAECO"], "حالة 3")
تأكد_يساوي(ف("data yellow window level dog loop list window"), ["TSIL", "GOD"], "حالة 4")
تأكد_يساوي(ف("data night kayak winter item the bridge"), ["EGDIRB", "EHT", "METI", "RETNIW", "THGIN"], "حالة 5")

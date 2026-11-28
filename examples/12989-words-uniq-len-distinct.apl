# مثال 12989 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق طول الكلمة كنص، ونطلع عدد المختلف
# words filter uniq, map len, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/12989-words-uniq-len-distinct.apl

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
      r.أضف(str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("code"), 1, "حالة 2")
تأكد_يساوي(ف("winter item purple tent forest orange"), 2, "حالة 3")
تأكد_يساوي(ف("eye item radar winter list loop radar tree"), 2, "حالة 4")
تأكد_يساوي(ف("data eye bridge stone noon loop apple lazy brown"), 3, "حالة 5")

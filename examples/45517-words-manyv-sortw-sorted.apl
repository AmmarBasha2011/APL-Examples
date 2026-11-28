# مثال 45517 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي
# words filter manyv, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/45517-words-manyv-sortw-sorted.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("purple"), ["elppru"], "حالة 2")
تأكد_يساوي(ف("river apple code code"), ["aelpp", "cdeo", "cdeo", "eirrv"], "حالة 3")
تأكد_يساوي(ف("ocean data silver stone radar quick"), ["aadrr", "aadt", "aceno", "cikqu", "eilrsv", "enost"], "حالة 4")
تأكد_يساوي(ف("quick item noon level noon radar light tree"), ["aadrr", "cikqu", "eellv", "eert", "eimt", "nnoo", "nnoo"], "حالة 5")

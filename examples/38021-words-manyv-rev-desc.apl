# مثال 38021 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي
# words filter manyv, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/38021-words-manyv-rev-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud noon forest"), ["tserof", "noon", "duolc"], "حالة 2")
تأكد_يساوي(ف("rocket ocean tree the"), ["tekcor", "naeco", "eert"], "حالة 3")
تأكد_يساوي(ف("jumps apple bridge pencil tent"), ["licnep", "elppa", "egdirb"], "حالة 4")
تأكد_يساوي(ف("summer purple brown rocket tent quick pencil list brown"), ["tekcor", "remmus", "licnep", "kciuq", "elprup"], "حالة 5")

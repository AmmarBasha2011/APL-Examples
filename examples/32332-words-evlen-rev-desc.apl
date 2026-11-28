# مثال 32332 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي
# words filter evlen, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/32332-words-evlen-rev-desc.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak river"), [], "حالة 2")
تأكد_يساوي(ف("planet the pencil bridge radar"), ["tenalp", "licnep", "egdirb"], "حالة 3")
تأكد_يساوي(ف("item rocket star list window star garden over"), ["wodniw", "tsil", "tekcor", "revo", "rats", "rats", "nedrag", "meti"], "حالة 4")
تأكد_يساوي(ف("planet eye quick banana pencil fox yellow silver star"), ["wolley", "tenalp", "revlis", "rats", "licnep", "ananab"], "حالة 5")

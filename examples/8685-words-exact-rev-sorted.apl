# مثال 8685 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي
# words filter exact, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/8685-words-exact-rev-sorted.apl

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
    لو طول(w) == 6:
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("over noon"), [], "حالة 2")
تأكد_يساوي(ف("cloud summer fox garden"), ["nedrag", "remmus"], "حالة 3")
تأكد_يساوي(ف("garden banana eye lazy pencil night"), ["ananab", "licnep", "nedrag"], "حالة 4")
تأكد_يساوي(ف("code loop data market radar the bridge"), ["egdirb", "tekram"], "حالة 5")

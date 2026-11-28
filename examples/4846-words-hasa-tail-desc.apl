# مثال 4846 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي
# words filter hasa, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/4846-words-hasa-tail-desc.apl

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
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple over noon"), ["pple"], "حالة 2")
تأكد_يساوي(ف("list pencil code over tent market"), ["arket"], "حالة 3")
تأكد_يساوي(ف("rocket planet fox jumps pencil ocean"), ["lanet", "cean"], "حالة 4")
تأكد_يساوي(ف("stone purple star forest brown brown"), ["tar"], "حالة 5")

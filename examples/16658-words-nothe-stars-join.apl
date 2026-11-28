# مثال 16658 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة
# words filter nothe, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/16658-words-nothe-stars-join.apl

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
    لو w != "the":
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("stone ocean"), "*stone* *ocean*", "حالة 2")
تأكد_يساوي(ف("over fox garden dog eye loop"), "*over* *fox* *garden* *dog* *eye* *loop*", "حالة 3")
تأكد_يساوي(ف("moon pencil lazy apple list planet noon winter"), "*moon* *pencil* *lazy* *apple* *list* *planet* *noon* *winter*", "حالة 4")
تأكد_يساوي(ف("forest tree the code over kayak garden winter light"), "*forest* *tree* *code* *over* *kayak* *garden* *winter* *light*", "حالة 5")

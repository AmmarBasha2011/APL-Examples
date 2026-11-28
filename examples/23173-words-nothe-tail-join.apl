# مثال 23173 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة
# words filter nothe, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/23173-words-nothe-tail-join.apl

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
      r.أضف(w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("quick"), "uick", "حالة 2")
تأكد_يساوي(ف("bridge moon jumps summer"), "ridge oon umps ummer", "حالة 3")
تأكد_يساوي(ف("list lazy silver star window stone item moon"), "ist azy ilver tar indow tone tem oon", "حالة 4")
تأكد_يساوي(ف("dog item tree data moon list bridge ocean noon"), "og tem ree ata oon ist ridge cean oon", "حالة 5")

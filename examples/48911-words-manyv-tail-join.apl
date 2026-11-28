# مثال 48911 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة
# words filter manyv, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/48911-words-manyv-tail-join.apl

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
      r.أضف(w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown the"), "", "حالة 2")
تأكد_يساوي(ف("garden cloud night radar"), "arden loud adar", "حالة 3")
تأكد_يساوي(ف("bridge data banana cloud kayak noon moon noon"), "ridge ata anana loud ayak oon oon oon", "حالة 4")
تأكد_يساوي(ف("purple night noon pencil cloud silver planet noon eye"), "urple oon encil loud ilver lanet oon ye", "حالة 5")

# مثال 37953 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق عكس الكلمة، ونطلع الدمج بمسافة
# words filter uniq, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/37953-words-uniq-rev-join.apl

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
      r.أضف(w[::-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market moon kayak"), "tekram", "حالة 2")
تأكد_يساوي(ف("radar light bridge lazy eye"), "thgil egdirb yzal", "حالة 3")
تأكد_يساوي(ف("cloud brown rocket code kayak over river purple"), "duolc nworb tekcor edoc revo", "حالة 4")
تأكد_يساوي(ف("dog apple night brown window tent pencil planet"), "god thgin nworb licnep tenalp", "حالة 5")

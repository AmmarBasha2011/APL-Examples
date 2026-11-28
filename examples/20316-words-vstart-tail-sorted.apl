# مثال 20316 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي
# words filter vstart, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/20316-words-vstart-tail-sorted.apl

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
    لو w[0] في "aeiou":
      r.أضف(w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("jumps silver kayak"), [], "حالة 2")
تأكد_يساوي(ف("cloud moon loop noon bridge"), [], "حالة 3")
تأكد_يساوي(ف("planet brown stone radar item quick garden over"), ["tem", "ver"], "حالة 4")
تأكد_يساوي(ف("level stone planet market forest bridge brown over eye"), ["ver", "ye"], "حالة 5")

# مثال 14306 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي
# words filter manyv, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/14306-words-manyv-stars-sorted.apl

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
      r.أضف("*" + w + "*")
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("rocket lazy banana"), ["*banana*", "*rocket*"], "حالة 2")
تأكد_يساوي(ف("loop radar banana eye lazy noon"), ["*banana*", "*eye*", "*loop*", "*noon*", "*radar*"], "حالة 3")
تأكد_يساوي(ف("noon tree silver market jumps"), ["*market*", "*noon*", "*silver*", "*tree*"], "حالة 4")
تأكد_يساوي(ف("cloud star lazy kayak river cloud"), ["*cloud*", "*cloud*", "*kayak*", "*river*"], "حالة 5")

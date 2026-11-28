# مثال 33636 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي
# words filter manyv, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/33636-words-manyv-twice-sorted.apl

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
      r.أضف(w + w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("over"), ["overover"], "حالة 2")
تأكد_يساوي(ف("tree silver quick moon"), ["moonmoon", "quickquick", "silversilver", "treetree"], "حالة 3")
تأكد_يساوي(ف("window light rocket tent cloud silver the forest"), ["cloudcloud", "forestforest", "rocketrocket", "silversilver", "windowwindow"], "حالة 4")
تأكد_يساوي(ف("star silver lazy lazy planet orange market dog"), ["marketmarket", "orangeorange", "planetplanet", "silversilver"], "حالة 5")

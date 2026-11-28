# مثال 7463 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي
# words filter uniq, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/7463-words-uniq-twice-sorted.apl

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
      r.أضف(w + w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market item"), ["itemitem", "marketmarket"], "حالة 2")
تأكد_يساوي(ف("apple purple rocket stone"), ["rocketrocket", "stonestone"], "حالة 3")
تأكد_يساوي(ف("lazy cloud radar yellow dog bridge silver"), ["bridgebridge", "cloudcloud", "dogdog", "lazylazy", "silversilver"], "حالة 4")
تأكد_يساوي(ف("yellow market the purple fox list apple planet"), ["foxfox", "listlist", "marketmarket", "planetplanet", "thethe"], "حالة 5")

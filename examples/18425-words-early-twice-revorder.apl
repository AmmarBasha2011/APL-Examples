# مثال 18425 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق تكرار الكلمة، ونطلع عكس الترتيب
# words filter early, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18425-words-early-twice-revorder.apl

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
    لو w[0] < "m":
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("moon"), [], "حالة 2")
تأكد_يساوي(ف("rocket ocean market bridge brown forest"), ["forestforest", "brownbrown", "bridgebridge"], "حالة 3")
تأكد_يساوي(ف("light winter list night data radar cloud cloud"), ["cloudcloud", "cloudcloud", "datadata", "listlist", "lightlight"], "حالة 4")
تأكد_يساوي(ف("light forest silver planet over market planet rocket"), ["forestforest", "lightlight"], "حالة 5")

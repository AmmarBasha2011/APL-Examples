# مثال 20103 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة
# words filter uniq, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/20103-words-uniq-twice-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud"), "cloudcloud", "حالة 2")
تأكد_يساوي(ف("market over lazy kayak"), "marketmarket overover lazylazy", "حالة 3")
تأكد_يساوي(ف("brown market winter dog moon eye yellow orange"), "brownbrown marketmarket winterwinter dogdog orangeorange", "حالة 4")
تأكد_يساوي(ف("jumps brown bridge kayak level quick fox cloud"), "jumpsjumps brownbrown bridgebridge quickquick foxfox cloudcloud", "حالة 5")

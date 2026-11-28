# مثال 19859 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق التحويل لكبير، ونطلع عكس الترتيب
# words filter hasa, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/19859-words-hasa-upper-revorder.apl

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
    لو "a" في w:
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("quick loop"), [], "حالة 2")
تأكد_يساوي(ف("noon code brown window orange"), ["ORANGE"], "حالة 3")
تأكد_يساوي(ف("night quick item light summer bridge code"), [], "حالة 4")
تأكد_يساوي(ف("tent ocean silver lazy radar level apple forest"), ["APPLE", "RADAR", "LAZY", "OCEAN"], "حالة 5")

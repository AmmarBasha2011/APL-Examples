# مثال 18042 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق تكرار الكلمة، ونطلع آخر عنصر
# words filter hasa, map twice, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18042-words-hasa-twice-last.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list dog star"), "starstar", "حالة 2")
تأكد_يساوي(ف("kayak rocket code cloud banana"), "bananabanana", "حالة 3")
تأكد_يساوي(ف("rocket ocean eye over garden"), "gardengarden", "حالة 4")
تأكد_يساوي(ف("quick planet night eye kayak market star"), "starstar", "حالة 5")


# apl-source:1
# مثال 7667 — أول حرف كبير لكل كلمة في الجملة رقم 11
# apl-source:2
# caps for sentence 11
# apl-source:3
# Demonstrates: متتاليات ومعالجة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/7667-sent10-caps.apl
# apl-source:6

# apl-source:7
# نقسم الجملة إلى كلمات
# apl-source:8
# ونعالجها حسب المطلوب
# apl-source:9

# apl-source:10
def تأكد_يساوي(فعلي, متوقع, اسم):
  # apl-source:11
  if فعلي != متوقع:
    # apl-source:12
    print("فشل:", اسم)
    # apl-source:13
    print("  متوقع:", متوقع)
    # apl-source:14
    print("  فعلي:", فعلي)
    # apl-source:15
    قياسي_نظام_اخرج(1)
  # apl-source:16
  print("ناجح:", اسم)
# apl-source:17

# apl-source:18
def ف(ن):
  # apl-source:19
  ر = []
  # apl-source:20
  for ك in ن.split(" "):
    # apl-source:21
    ر = ر + [ك[0].upper() + ك[1:]]
  # apl-source:22
  return " ".join(ر)
# apl-source:23

# apl-source:24
تأكد_يساوي(ف("red blue green red blue red"), "Red Blue Green Red Blue Red", "حالة 1")
# apl-source:25
تأكد_يساوي(ف("nile river nile delta river"), "Nile River Nile Delta River", "حالة 2")
# apl-source:26
تأكد_يساوي(ف("bread milk bread eggs milk bread"), "Bread Milk Bread Eggs Milk Bread", "حالة 3")
# apl-source:27


# apl-source:1
# مثال 7738 — تكرار كل كلمة في الجملة رقم 19
# apl-source:2
# freq for sentence 19
# apl-source:3
# Demonstrates: متتاليات ومعالجة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/7738-sent18-freq.apl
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
  د = {}
  # apl-source:20
  for ك in ن.split(" "):
    # apl-source:21
    د[ك] = د.get(ك, 0) + 1
  # apl-source:22
  return د
# apl-source:23

# apl-source:24
تأكد_يساوي(ف("left right left left right"), {"left": 3, "right": 2}, "حالة 1")
# apl-source:25
تأكد_يساوي(ف("to be or not to be"), {"to": 2, "be": 2, "or": 1, "not": 1}, "حالة 2")
# apl-source:26
تأكد_يساوي(ف("we love data and data loves us"), {"we": 1, "love": 1, "data": 2, "and": 1, "loves": 1, "us": 1}, "حالة 3")
# apl-source:27

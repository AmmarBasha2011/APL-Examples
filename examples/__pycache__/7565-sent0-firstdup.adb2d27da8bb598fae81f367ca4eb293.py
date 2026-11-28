
# apl-source:1
# مثال 7565 — أول كلمة تتكرر في الجملة رقم 1
# apl-source:2
# firstdup for sentence 1
# apl-source:3
# Demonstrates: متتاليات ومعالجة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/7565-sent0-firstdup.apl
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
    if ك in د:
      # apl-source:22
      return ك
    # apl-source:23
    د[ك] = 1
  # apl-source:24
  return ""
# apl-source:25

# apl-source:26
تأكد_يساوي(ف("the cat and the dog and the bird"), "the", "حالة 1")
# apl-source:27
تأكد_يساوي(ف("one fish two fish red fish blue fish"), "fish", "حالة 2")
# apl-source:28
تأكد_يساوي(ف("run run run fast fast slow"), "run", "حالة 3")
# apl-source:29

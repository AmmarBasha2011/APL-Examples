
# apl-source:1
# مثال 4210 — أطول كلمة (الأولى عند التساوي) في الجملة رقم 1
# apl-source:2
# longest for sentence 1
# apl-source:3
# Demonstrates: متتاليات ومعالجة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/4210-sent0-longest.apl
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
  ر = ""
  # apl-source:20
  for ك in ن.split(" "):
    # apl-source:21
    if len(ك) > len(ر):
      # apl-source:22
      ر = ك
  # apl-source:23
  return ر
# apl-source:24

# apl-source:25
تأكد_يساوي(ف("the cat and the dog and the bird"), "bird", "حالة 1")
# apl-source:26
تأكد_يساوي(ف("one fish two fish red fish blue fish"), "fish", "حالة 2")
# apl-source:27
تأكد_يساوي(ف("run run run fast fast slow"), "fast", "حالة 3")
# apl-source:28

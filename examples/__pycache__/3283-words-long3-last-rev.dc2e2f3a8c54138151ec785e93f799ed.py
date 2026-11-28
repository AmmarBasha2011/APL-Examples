
# apl-source:1
# مثال 3283 — القائمة معكوسة: الكلمات الأطول من 3 حروف ثم (آخر حرف)
# apl-source:2
# rev of last over words long3
# apl-source:3
# Demonstrates: معالجة النصوص
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/3283-words-long3-last-rev.apl
# apl-source:6

# apl-source:7
# نقسم النص إلى كلمات
# apl-source:8
# نصفّي ثم نحوّل كل كلمة
# apl-source:9
# ونرجع: القائمة معكوسة
# apl-source:10

# apl-source:11
def تأكد_يساوي(فعلي, متوقع, اسم):
  # apl-source:12
  if فعلي != متوقع:
    # apl-source:13
    print("فشل:", اسم)
    # apl-source:14
    print("  متوقع:", متوقع)
    # apl-source:15
    print("  فعلي:", فعلي)
    # apl-source:16
    قياسي_نظام_اخرج(1)
  # apl-source:17
  print("ناجح:", اسم)
# apl-source:18

# apl-source:19
def ف(ن):
  # apl-source:20
  ر = []
  # apl-source:21
  for ك in ن.split(" "):
    # apl-source:22
    if len(ك) > 3:
      # apl-source:23
      ر = ر + [ك[len(ك) - 1]]
  # apl-source:24
  return ر[::-1]
# apl-source:25

# apl-source:26
تأكد_يساوي(ف("the cat sat on the mat"), [], "حالة 1")
# apl-source:27
تأكد_يساوي(ف("apl makes code simple and fun"), ["e", "e", "s"], "حالة 2")
# apl-source:28
تأكد_يساوي(ف("one two three four five six"), ["e", "r", "e"], "حالة 3")
# apl-source:29
تأكد_يساوي(ف("a bb ccc dddd eeeee"), ["e", "d"], "حالة 4")
# apl-source:30
تأكد_يساوي(ف("to be or not to be that is the question"), ["n", "t"], "حالة 5")
# apl-source:31
تأكد_يساوي(ف("data data data code code apl"), ["e", "e", "a", "a", "a"], "حالة 6")
# apl-source:32
تأكد_يساوي(ف("learning to program is learning to think"), ["k", "g", "m", "g"], "حالة 7")
# apl-source:33
تأكد_يساوي(ف("hello"), ["o"], "حالة 8")
# apl-source:34

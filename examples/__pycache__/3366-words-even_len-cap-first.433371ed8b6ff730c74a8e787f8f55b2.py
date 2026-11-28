
# apl-source:1
# مثال 3366 — الأول: الكلمات ذات الطول الزوجي ثم (أول حرف كبير)
# apl-source:2
# first of cap over words even_len
# apl-source:3
# Demonstrates: معالجة النصوص
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/3366-words-even_len-cap-first.apl
# apl-source:6

# apl-source:7
# نقسم النص إلى كلمات
# apl-source:8
# نصفّي ثم نحوّل كل كلمة
# apl-source:9
# ونرجع: الأول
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
    if len(ك) % 2 == 0:
      # apl-source:23
      ر = ر + [ك[0].upper() + ك[1:]]
  # apl-source:24
  if len(ر) == 0:
    # apl-source:25
    return "لا شيء"
  # apl-source:26
  return ر[0]
# apl-source:27

# apl-source:28
تأكد_يساوي(ف("the cat sat on the mat"), "On", "حالة 1")
# apl-source:29
تأكد_يساوي(ف("apl makes code simple and fun"), "Code", "حالة 2")
# apl-source:30
تأكد_يساوي(ف("one two three four five six"), "Four", "حالة 3")
# apl-source:31
تأكد_يساوي(ف("a bb ccc dddd eeeee"), "Bb", "حالة 4")
# apl-source:32
تأكد_يساوي(ف("to be or not to be that is the question"), "To", "حالة 5")
# apl-source:33
تأكد_يساوي(ف("data data data code code apl"), "Data", "حالة 6")
# apl-source:34
تأكد_يساوي(ف("learning to program is learning to think"), "Learning", "حالة 7")
# apl-source:35
تأكد_يساوي(ف("hello"), "لا شيء", "حالة 8")
# apl-source:36

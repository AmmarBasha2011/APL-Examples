
# apl-source:1
# مثال 6139 — قائمة: كل الكلمات ثم (أول حرف كبير)
# apl-source:2
# list of cap over words all
# apl-source:3
# Demonstrates: معالجة النصوص
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/6139-words-all-cap-list.apl
# apl-source:6

# apl-source:7
# نقسم النص إلى كلمات
# apl-source:8
# نصفّي ثم نحوّل كل كلمة
# apl-source:9
# ونرجع: قائمة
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
    if 1 == 1:
      # apl-source:23
      ر = ر + [ك[0].upper() + ك[1:]]
  # apl-source:24
  return ر
# apl-source:25

# apl-source:26
تأكد_يساوي(ف("the cat sat on the mat"), ["The", "Cat", "Sat", "On", "The", "Mat"], "حالة 1")
# apl-source:27
تأكد_يساوي(ف("apl makes code simple and fun"), ["Apl", "Makes", "Code", "Simple", "And", "Fun"], "حالة 2")
# apl-source:28
تأكد_يساوي(ف("one two three four five six"), ["One", "Two", "Three", "Four", "Five", "Six"], "حالة 3")
# apl-source:29
تأكد_يساوي(ف("a bb ccc dddd eeeee"), ["A", "Bb", "Ccc", "Dddd", "Eeeee"], "حالة 4")
# apl-source:30
تأكد_يساوي(ف("to be or not to be that is the question"), ["To", "Be", "Or", "Not", "To", "Be", "That", "Is", "The", "Question"], "حالة 5")
# apl-source:31
تأكد_يساوي(ف("data data data code code apl"), ["Data", "Data", "Data", "Code", "Code", "Apl"], "حالة 6")
# apl-source:32
تأكد_يساوي(ف("learning to program is learning to think"), ["Learning", "To", "Program", "Is", "Learning", "To", "Think"], "حالة 7")
# apl-source:33
تأكد_يساوي(ف("hello"), ["Hello"], "حالة 8")
# apl-source:34

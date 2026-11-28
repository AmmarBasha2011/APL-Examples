
# apl-source:1
# مثال 3384 — قائمة: كل الكلمات ثم (كلمة معكوسة)
# apl-source:2
# list of rev over words all
# apl-source:3
# Demonstrates: معالجة النصوص
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/3384-words-all-rev-list.apl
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
      ر = ر + [ك[::-1]]
  # apl-source:24
  return ر
# apl-source:25

# apl-source:26
تأكد_يساوي(ف("the cat sat on the mat"), ["eht", "tac", "tas", "no", "eht", "tam"], "حالة 1")
# apl-source:27
تأكد_يساوي(ف("apl makes code simple and fun"), ["lpa", "sekam", "edoc", "elpmis", "dna", "nuf"], "حالة 2")
# apl-source:28
تأكد_يساوي(ف("one two three four five six"), ["eno", "owt", "eerht", "ruof", "evif", "xis"], "حالة 3")
# apl-source:29
تأكد_يساوي(ف("a bb ccc dddd eeeee"), ["a", "bb", "ccc", "dddd", "eeeee"], "حالة 4")
# apl-source:30
تأكد_يساوي(ف("to be or not to be that is the question"), ["ot", "eb", "ro", "ton", "ot", "eb", "taht", "si", "eht", "noitseuq"], "حالة 5")
# apl-source:31
تأكد_يساوي(ف("data data data code code apl"), ["atad", "atad", "atad", "edoc", "edoc", "lpa"], "حالة 6")
# apl-source:32
تأكد_يساوي(ف("learning to program is learning to think"), ["gninrael", "ot", "margorp", "si", "gninrael", "ot", "kniht"], "حالة 7")
# apl-source:33
تأكد_يساوي(ف("hello"), ["olleh"], "حالة 8")
# apl-source:34

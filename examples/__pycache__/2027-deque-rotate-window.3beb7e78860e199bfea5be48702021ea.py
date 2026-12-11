
# apl-source:1
# مثال 2027 — طابور مزدوج ودورانه
# apl-source:2
# Deque and rotation
# apl-source:3
# Demonstrates: deque، rotate، طرفين
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2027-deque-rotate-window.apl
# apl-source:6

# apl-source:7
# deque بيضيف ويشيل من الطرفين بسرعة.
# apl-source:8
# rotate بيدوّر العناصر، وده اللي بيعمل نافذة متحركة.
# apl-source:9

# apl-source:10
from collections import deque
# apl-source:11

# apl-source:12
ط = deque([1, 2, 3, 4])
# apl-source:13
print(ط)
# apl-source:14

# apl-source:15
# دوران لليمين خطوة، ولليسار خطوتين
# apl-source:16
ط.rotate(1)
# apl-source:17
print(ط)
# apl-source:18
ط.rotate(-2)
# apl-source:19
print(ط)
# apl-source:20

# apl-source:21
# الإضافة من الطرفين، والحذف منهما
# apl-source:22
ط.appendleft(0)
# apl-source:23
ط.append(9)
# apl-source:24
print(ط)
# apl-source:25
print(ط.popleft(), ط.pop(), ط)
# apl-source:26

# apl-source:27
# نافذة متحركة: مجموع كل 3 عناصر متتالية
# apl-source:28
أرقام = [1, 2, 3, 4, 5]
# apl-source:29
نافذة = deque(maxlen=3)
# apl-source:30
مجاميع = []
# apl-source:31
for ر in أرقام:
    # apl-source:32
    نافذة.append(ر)
    # apl-source:33
    if len(نافذة) == 3:
        # apl-source:34
        مجاميع.append(sum(نافذة))
# apl-source:35
print(مجاميع)
# apl-source:36

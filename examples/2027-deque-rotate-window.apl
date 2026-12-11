# مثال 2027 — طابور مزدوج ودورانه
# Deque and rotation
# Demonstrates: deque، rotate، طرفين
#
# Run:  python apl.py examples/2027-deque-rotate-window.apl

# deque بيضيف ويشيل من الطرفين بسرعة.
# rotate بيدوّر العناصر، وده اللي بيعمل نافذة متحركة.

من collections استورد deque

ط = deque([1, 2, 3, 4])
اطبع(ط)

# دوران لليمين خطوة، ولليسار خطوتين
ط.rotate(1)
اطبع(ط)
ط.rotate(-2)
اطبع(ط)

# الإضافة من الطرفين، والحذف منهما
ط.appendleft(0)
ط.append(9)
اطبع(ط)
اطبع(ط.popleft(), ط.pop(), ط)

# نافذة متحركة: مجموع كل 3 عناصر متتالية
أرقام = [1, 2, 3, 4, 5]
نافذة = deque(maxlen=3)
مجاميع = []
لكل ر في أرقام:
    نافذة.append(ر)
    لو طول(نافذة) == 3:
        مجاميع.append(sum(نافذة))
اطبع(مجاميع)

# مثال 2026 — عدّاد الكلمات الأكثر تكرارًا
# Counter: the most repeated words
# Demonstrates: Counter، most_common، عناصر
#
# Run:  python apl.py examples/2026-counter-top-words.apl

# Counter بيعد أي عنصر بيتكرر، وبيرتب النتيجة بالتكرار.
# most_common(ن) بيرجع أعلى ن عناصر.

من collections استورد Counter

نص = "كتاب قلم كتاب شنطة قلم كتاب"
عدّاد = Counter(نص.تقسيم(" "))
اطبع(عدّاد)
اطبع(عدّاد.most_common(2))

# الوصول المباشر لعدد كلمة، وصفر لو مش موجودة
اطبع(عدّاد["كتاب"], عدّاد["كرسي"])

# عدّ الحروف
حروف = Counter("مدرسة")
اطبع(sorted(حروف.items()))

# طرح عدّادين: الفرق بين نصين
أ = Counter("aab")
ب = Counter("ab")
اطبع(أ - ب)

# أكتر حرف
اطبع(حروف.most_common(1)[0])

# مثال 2057 — أكبر وأصغر عدد عناصر
# Largest and smallest items
# Demonstrates: nlargest، nsmallest، كومة
#
# Run:  python apl.py examples/2057-heapq-nlargest.apl

# nlargest و nsmallest بيرجعوا أعلى ن عناصر مرتبة،
# وده أسرع من ترتيب القائمة كلها لما ن صغير.

من heapq استورد nlargest, nsmallest, heapify, heappop

درجات = [72, 95, 60, 88, 91, 70, 99]
اطبع(nlargest(3, درجات))
اطبع(nsmallest(2, درجات))

# بمفتاح: أطول 3 كلمات
كلمات = ["بيت", "مدرسة", "قلم", "جامعة", "شمس"]
اطبع(nlargest(3, كلمات, key=(ك) => طول(ك)))

# كومة صغرى: الأصغر دايماً في المقدمة
ق = [5, 1, 9, 3]
heapify(ق)
اطبع(ق[0])
اطبع(heappop(ق), heappop(ق))

# ترتيب كامل من كومة
اطبع([heappop(ق) لكل _ في نطاق(طول(ق))])

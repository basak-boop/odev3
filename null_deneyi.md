## Deney 1

Tahminim: İkisinin de 8 çıkacağını düşünüyorum çünkü COUNT satır sayısını verir.
Sonuç: COUNT(*) = 8, COUNT(phone) = 5
Yorum: COUNT(*) tüm satırları sayarken COUNT(phone) yalnızca NULL olmayan değerleri sayar. customer tablosunda 3 kişinin telefonu NULL olduğu için 5 çıktı.

## Deney 2

Tahminim: İkisinin aynı sonucu vereceğini sanıyorum, ortalama toplamın adede bölümüdür.
Sonuç: AVG(age) ≈ 20.83, SUM(age) / COUNT(*) = 15
Yorum: AVG NULL değerleri hariç tutup dolu 6 satıra bölerken SUM(age) / COUNT(*) toplamı tüm 8 satıra böler ve integer bölmesi nedeniyle küsurat atılarak 15 kalır.

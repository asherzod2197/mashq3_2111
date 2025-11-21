-- 1. Narxi 1 000 000 so‘mdan 5 000 000 so‘m gacha bo‘lgan va chegirmasi 10% dan yuqori bo‘lgan mahsulotlarni toping.
SELECT DISTINCT 
    mahsulot_id, nomi, narx, chegirma 
FROM mahsulotlar 
WHERE narx BETWEEN 1000000 AND 5000000 
  AND chegirma > 10;
------------------------------------------------------------

-- 2. Har bir brend bo‘yicha mahsulotlar sonini va ularning o‘rtacha narxini hisoblang.
SELECT 
    brend, 
    COUNT(*) AS mahsulotlar_soni,
    ROUND(AVG(narx), 2) AS ortacha_narx
FROM mahsulotlar
GROUP BY brend
ORDER BY mahsulotlar_soni DESC;
------------------------------------------------------------

-- 3. Omborda 100 tadan kam qolgan va holati "active" bo‘lgan mahsulotlarni narxi bo‘yicha kamayish tartibida chiqaring.
SELECT 
    mahsulot_id, nomi, narx, omborda_soni
FROM mahsulotlar
WHERE omborda_soni < 100 
  AND holati = 'active'
ORDER BY narx DESC;
------------------------------------------------------------

-- 4. 2024-yil avgust oyida qo‘shilgan va kategoriya_id 6 yoki 7 bo‘lgan mahsulotlarning nomini va narxini ko‘rsating.
SELECT 
    nomi, narx, qoshilgan_sana
FROM mahsulotlar
WHERE qoshilgan_sana >= '2024-08-01' 
  AND qoshilgan_sana < '2024-09-01'
  AND kategoriya_id IN (6, 7)
ORDER BY narx DESC;
------------------------------------------------------------

-- 5. Eng qimmat 5 ta mahsulotni toping va ularning nomi, narxi, chegirmasi va yakuniy narxini (narx – chegirma) hisoblang.
SELECT 
    nomi,
    narx,
    chegirma,
    (narx - (narx * chegirma / 100)) AS yakuniy_narx
FROM mahsulotlar
ORDER BY narx DESC
LIMIT 5;
------------------------------------------------------------

-- 6. Rangi "Qora" bo‘lgan va vazni 1 kg dan kam bo‘lgan mahsulotlarning umumiy ombordagi sonini aniqlang.
SELECT 
    SUM(omborda_soni) AS qora_mahsulotlar_umumiy_soni
FROM mahsulotlar
WHERE rang = 'Qora' 
  AND vazn_kg < 1;

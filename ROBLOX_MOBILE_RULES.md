# Roblox Mobil Oyun Kuralları

Bu dosya, Roblox Studio Mobile üzerinde geliştirilen oyun için kuralları içerir. Bu repodaki skill'lerden ya da genel Roblox önerilerinden önce bu kurallar geçerlidir.

## Mobil ortam kısıtları

- **`require` kullanılmaz.** Mobil Studio'da `require` hata veriyor.
- **ModuleScript kullanılmaz.** Mobil Studio'da ModuleScript hata veriyor.
- Kod tek script içinde toplanır. Gerekirse aynı script içinde fonksiyonlar ve tablolar kullanılır.
- Skill'lerdeki ModuleScript ya da `require` önerileri bu kuralla çeliştiğinde bu kural önceliklidir.

## Script uzunluk kuralları

- Script 10.000 karakterin altındaysa **tek parça** olarak verilir.
- 10.000 karakteri geçiyorsa **2 parçaya** bölünür.
- Çok uzunsa **en fazla 3 parça** olur. 3'ten fazla parça verilmez.
- Parçalar, hangi Script'in neresine yapıştırılacağı belirtilerek verilir (ör. "Parça 1/2").

## Geliştirme sırası

1. Oyun fikri ve türü netleştirilir.
2. Tek script ile iskelet: oyuncu doğması, temel döngü, puan/ilerleme.
3. Mobil dokunmatik kontroller ve erken test.
4. UI: skor, can veya süre göstergesi, başlangıç ekranı.
5. Veri kaydı (en sona, isteğe bağlı).

## Yazım kuralları

- Kod Luau ile yazılır.
- Her parçanın başında hangi Script'e konacağı yazılır.

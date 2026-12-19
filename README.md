# Güven Braille Klavye: Liblouis

Bu depo, Güven Braille Klavye'nin kullandığı Liblouis'i ve bizim yaptığımız değişiklikleri içerir. Liblouis, Braille çevirisini yapan açık kaynak kütüphanedir (https://github.com/liblouis/liblouis). Lisansı GNU Lesser General Public License 2.1 ya da sonraki sürümleridir (`COPYING.LESSER`). Bu depodaki her şey aynı lisansla dağıtılır.

Güven Braille Klavye, Liblouis'i ayrı bir paylaşımlı kütüphane olarak kullanır: Android'de `liblouis.so`, iPhone ve iPad'de `Liblouis.framework`. Uygulamanın geri kalanı bu deponun parçası değildir.

## Sürüm

Liblouis 3.40.0 (30 Kasım 2026). Özgün kaynak: https://github.com/liblouis/liblouis/releases/tag/v3.40.0

Güven Braille Klavye 16 Aralık 2026'ya kadar Liblouis 3.35.0'ı kullandı; o sürümün kaynağı bu deponun geçmişindedir. 3.40.0'a geçerken aşağıdaki değişiklikler aynen taşındı.

## Değişiklikler

Kaynak dosyalar:
- `liblouis/lou_backTranslateString.c` ve `liblouis/internal.h`, 3 Eylül 2026: Geri çeviriye hücrelerin önündeki ve arkasındaki metin verilebiliyor (`_lou_backTranslateWithContext`). Türkçe kısaltmalı yazımda kelimenin bağlamı için. 16 Aralık 2026'da 3.40.0'a taşındı.
- `liblouis/metadata.c`, 15 Ağustos 2026: `CHARSIZE` `%ld` yerine `%zu` ile yazılıyor.

Tablolar:
- `tables/tr-g1.ctb`: Türkçe kısaltmasız tablo. Harfler, rakamlar ve noktalama İngilizce UEB tablolarından değil `tr-guven-base.cti`'den gelir. Değişiklik tarihleri: 13 Mayıs, 6 Haziran ve 21 Temmuz 2026.
- `tables/tr-g2.ctb`: Türkçe kısaltmalı tablo. Ekler ve kökler, sayılar, kesme işareti ve @ için kurallar; bir bilgisayar kısaltması kaldırıldı; 2345-12 "tabiat" yazar. Değişiklik tarihleri: 13 ve 31 Mayıs, 6 Haziran, 7, 16, 17 ve 21 Temmuz, 12, 22 ve 27 Ağustos, 1 ve 7 Eylül, 30 Ekim ve 8 Kasım 2026.
- `tables/tr-guven-base.cti`: Güven Braille Klavye için yazıldı (MEB Türkçe Braille Yazım Rehberi 1991 esas alınarak); Türkçe tabloların temel karakter ve noktalama tanımları. Aynı lisansla (LGPL 2.1 ya da sonrası) dağıtılır. 17 Aralık 2026: I'nın küçüğü ı, İ'nin küçüğü i tanımları öbür harf tanımlarından önceye alındı.
- `tables/ar-ar-g1-guven.utb`: Arapça kısaltmasız; `ar-ar-g1.utb` ve şeddenin harften önce yazıldığı hücreleri geri çeviren kurallar. 8 ve 15 Aralık 2026.
- `tables/es-g1-guven.ctb` ve `tables/es-chardefs-guven.cti`: İspanyolca kısaltmasız; `es-g1.ctb` ve `es-chardefs.cti`'nin kopyaları, €, …, ‰ ve — Unicode kod noktalarıyla, ¿ ve ¡ sözcük başında. 15 Aralık 2026.
- `tables/de-g0-guven.utb`, `tables/de-chardefs6-guven.cti` ve `tables/de-g0-core-guven.uti`: Almanca kısaltmasız; `de-g0.utb`'nin ve iki dosyasının kopyaları, hücreleri geri çevirmek için düzeltmelerle. 15 ve 16 Aralık 2026. 17 Aralık 2026: harften ya da kelime içindeki kesmeden sonra 4. nokta ve e "é", öbür yerlerde euro işareti okunur (BSKDL 2.8.1 ve 2.8.2).
- `tables/fr-bfu-comp6-guven.utb`: Fransızca kısaltmasız; `fr-bfu-comp6.utb` ve sayıları CBFU'ya göre geri çeviren kurallar. 16 Aralık 2026.
- `tables/ru-litbrl-guven.utb`: Rusça kısaltmasız; Liblouis 3.40.0'ın `ru-litbrl-detailed.utb` tablosunu (değiştirilmeden, `tables/ru-litbrl-detailed.utb`) içerir ve tireyi, sayıları, Roma rakamlarını ve kapanış parantezini ГОСТ Р 58511-2019'a göre geri çeviren kurallar ekler. 18 Aralık 2026.
- `tables/az-g1-guven.utb`: Azerice kısaltmasız; Güven Braille Klavye için yazıldı. `tr-guven-base.cti`'nin Türkçe harflerini, rakamlarını ve noktalamasını kullanır, ə'yı 3-4 ve eğik çizgiyi 5-6 3-4 yazar. 18 Aralık 2026.
- `tables/bg-guven.utb`: Bulgarca kısaltmasız; Liblouis 3.40.0'ın `bg.utb` tablosunun kopyası. Geri çeviride 4-6 2-4 büyük И, 4-6 1-3-4 büyük М okunur (Ukraynaca І ve mikro işareti değil); 1-3-4-5 1-2-3-5 2-5-6 yalnız kelime başında №, kelime içinde н, р ve noktadır ("БНР."). 18 Aralık 2026.
- `tables/sr-g1-guven.ctb`, `tables/sr-g1-cyrl-guven.ctb` ve `tables/sr-g1-guven-common.cti`: Sırpça kısaltmasız, Latin ve Kiril alfabe; Güven Braille Klavye için yazıldı. Latin tablo Liblouis 3.40.0'ın `sr-g1.ctb` tablosunu değiştirmeden içerir; Kiril tablo aynı tablonun parçalarını Kiril harfler önce gelecek sırayla alır, bu yüzden iki alfabenin ortak hücreleri Kiril harf okunur (1-2-6 љ). Ortak dosyanın kuralları geri çeviride iki parantezi (2-3-5-6; harften, sayıdan ya da cümle sonu işaretinden sonra kapanış), „ ve “ tırnaklarını, kelime içindeki "o,"yu ve sayı içindeki tire ile artıyı okur; Kiril tabloda `sr-common.cti`'nin Latin harfle yazılmış sekiz özel kelimesi Kiril karşılıklarıyla okunur ("танјуг"). 18 ve 19 Aralık 2026.
- `tables/it-g1-guven.utb`: İtalyanca kısaltmasız; Güven Braille Klavye için yazıldı. Liblouis 3.40.0'ın `it-it-comp6.utb` tablosunu (bu depoda değiştirilmeden) içerir. Geri çeviride kelime sonundaki kesme işaretini, kelime sonundaki ì'yi, iki harf arasındaki eğik çizgiyi, büyük aksanlı harfleri, yüzdeyi ve sayıdan sonraki noktalamayı okur; Codice Braille Italiano'ya (Biblioteca Italiana per i Ciechi) göre binde, derece, dakika ve saniye, sıra sayısı ve basit kesri de okur. 19 Aralık 2026.
- `tables/pt-g1-guven.utb`: Portekizce kısaltmasız; Güven Braille Klavye için yazıldı. Liblouis 3.40.0'ın `pt-pt-g1.utb` tablosunu (bu depoda değiştirilmeden) içerir. Geri çeviriyi Grafia Braille para a Língua Portuguesa'nın 2018 baskısına (Ministério da Educação, Brezilya) göre düzeltir: sayı içindeki binlik ayırıcı, alt hücre rakamlarıyla sıra sayısı, büyüktür işareti, dakika, saniye ve parmak, kelime başındaki d' ile Sant'taki kesme işareti, sayının çevresindeki yalın parantez ve köşeli parantez, kelime içinde açılan bileşik parantez, tek ve açılı tırnak, uzun tire, &, versus, oklar, madde işaretleri, ★, †, ¥, § ve sayıdan önceki artı; büyük harfli kelime tireden ve kesmeden sonra da sürer. 19 Aralık 2026.
- `tables/hi-g1-guven.utb`: Hintçe kısaltmasız; Güven Braille Klavye için yazıldı. Liblouis 3.40.0'ın `hi-in-g1.utb`, `devanagari.cti` ve `en-in-g1.ctb` tablolarını (bu depoda değiştirilmeden) içerir. Geri çeviriyi Bharati Braille 2.1'e (NIEPVD, Temmuz 2026) göre düzeltir: harften sonraki 6 visargadır, kelime sonundaki 3-5-6 झ'dır ve tırnakla açılan kelimede kapanan tırnaktır, uzun tire, üç nokta, danda ve çift danda, iki nokta üst üste, kelime başındaki ऋ, rakamlar uluslararası rakamdır; İngilizce işaretlerin Hintçe harflerle çakıştığı yerler (भत, ंदग, ीई) harf okunur. İleri çeviride र् ünsüzden önce yazılır ("भर्ती"). 20 Aralık 2026.
- `tables/en-us-g3-guven.ctb` ve `tables/en-us-g3-guven-*.cti`: İngilizce ABD Grade 3; Nalin Sathyan'ın `en-us-g3-abk.ctb` tablosunun kuralları (telif 2019-2020 IBus-Braille Development Team, https://github.com/zendalona/libbraille-input), yazarın 1 Kasım 2026 tarihli yazılı izniyle; `en-us-g2.ctb`'nin üstüne, Güven'in geri çeviri düzeltmeleriyle. 9 Ağustos ve 1 Kasım 2026.

Öteki kaynak dosyalar ve tablolar Liblouis 3.40.0'dakiyle birebir aynıdır. `liblouis/config.h` ve `liblouis/liblouis.h`, Liblouis'in kurulumunun ürettiği dosyalardır.

## Derleme

Android NDK ile: `ndk-build NDK_PROJECT_PATH=. APP_BUILD_SCRIPT=Android.mk`. Sonuç `liblouis.so` kütüphanesidir. Kendi derlediğiniz bir `liblouis.so`, aynı arayüzü korudukça uygulamadakinin yerine kullanılabilir.

iPhone ve iPad için, Xcode kurulu bir Mac'te: `./build-apple.sh`. Sonuç `build/apple/Liblouis.xcframework`'tür; içinde iPhone ve iPad, iOS simülatörü ve Mac için ayrı, dinamik `Liblouis.framework` kütüphaneleri vardır. Güven Braille Klavye'nin iPhone ve iPad sürümü Liblouis'i bu kütüphane olarak, uygulamanın kendi kodundan ayrı yükler.

## Emeği geçenler

Liblouis'i yazanlar `AUTHORS` dosyasındadır. Türkçe tabloların yazarları dosyaların başında anılır: Braille Teknik Ltd. (Uğur Gürbüz), Greg Kearney, Arend Arends, Oğuz Uğur, Attila Hammer ve Ozancan Karataş.

Güven Braille Klavye için yazılan tabloların ve Liblouis tablolarında yapılan değişikliklerin telif hakkı Semih Güven'e (Güven Apps) aittir; her dosyanın başında `Copyright (C) 2026 Semih Güven (Güven Apps)` satırıyla anılır ve aynı lisansla (LGPL 2.1 ya da sonrası) dağıtılır.

---

# Güven Braille Klavye: Liblouis (English)

This repository holds the Liblouis that Güven Braille Klavye uses, with our changes. Liblouis is the open source braille translation library (https://github.com/liblouis/liblouis), licensed under the GNU Lesser General Public License 2.1 or later (`COPYING.LESSER`); everything here is distributed under the same license. Güven Braille Klavye loads Liblouis as its own shared library: `liblouis.so` on Android, `Liblouis.framework` on iPhone and iPad; the rest of the app is not part of this repository.

Version: Liblouis 3.40.0 (30 November 2026), https://github.com/liblouis/liblouis/releases/tag/v3.40.0. Güven Braille Klavye used Liblouis 3.35.0 until 16 December 2026; that source is in this repository's history. The changes below were carried over unchanged.

Changes:
- `liblouis/lou_backTranslateString.c` and `liblouis/internal.h`, 3 September 2026: back-translation can be given the text before and after the cells (`_lou_backTranslateWithContext`), for Turkish Grade 2. Carried over to 3.40.0 on 16 December 2026.
- `liblouis/metadata.c`, 15 August 2026: `CHARSIZE`, a `size_t`, is printed with `%zu` instead of `%ld`.
- `tables/tr-g1.ctb`: Turkish uncontracted; letters, digits and punctuation come from `tr-guven-base.cti` instead of the English UEB include chain. Changed on 13 May, 6 June and 21 July 2026.
- `tables/tr-g2.ctb`: Turkish Grade 2; rules for suffixes and roots, numbers, the apostrophe and the at sign; one computer contraction removed; "tabiat" for 2345-12. Changed on 13 and 31 May, 6 June, 7, 16, 17 and 21 July, 12, 22 and 27 August, 1 and 7 September, 30 October and 8 November 2026.
- `tables/tr-guven-base.cti`: written for Güven Braille Klavye, the base character and punctuation definitions of the Turkish tables; released under the same license (LGPL 2.1 or later). 17 December 2026: the lowercase of I (ı) and of İ (i) are defined before the other letter definitions.
- `tables/ar-ar-g1-guven.utb`: Arabic uncontracted; `ar-ar-g1.utb` plus rules that read back shadda typed before its letter. 8 and 15 December 2026.
- `tables/es-g1-guven.ctb` and `tables/es-chardefs-guven.cti`: Spanish uncontracted; copies of `es-g1.ctb` and `es-chardefs.cti` with €, …, ‰ and — at their Unicode code points and ¿ and ¡ at a word's start. 15 December 2026.
- `tables/de-g0-guven.utb`, `tables/de-chardefs6-guven.cti` and `tables/de-g0-core-guven.uti`: German uncontracted; copies of `de-g0.utb` and two of its files with fixes for reading cells back. 15 and 16 December 2026. 17 December 2026: dot 4 and e after a letter or an apostrophe inside a word reads back as "é", elsewhere as the euro sign (BSKDL 2.8.1 and 2.8.2).
- `tables/fr-bfu-comp6-guven.utb`: French uncontracted; `fr-bfu-comp6.utb` plus rules that read numbers back as the CBFU writes them. 16 December 2026.
- `tables/ru-litbrl-guven.utb`: Russian uncontracted; includes Liblouis 3.40.0's `ru-litbrl-detailed.utb` (unchanged, `tables/ru-litbrl-detailed.utb`) and adds rules that read the dash, numbers, Roman numerals and the closing parenthesis back as ГОСТ Р 58511-2019 writes them. 18 December 2026.
- `tables/az-g1-guven.utb`: Azerbaijani uncontracted; written for Güven Braille Klavye. It uses the Turkish letters, digits and punctuation of `tr-guven-base.cti` and writes ə as 3-4 and the slash as 5-6 3-4. 18 December 2026.
- `tables/bg-guven.utb`: Bulgarian uncontracted; a copy of Liblouis 3.40.0's `bg.utb`. In back-translation 4-6 2-4 reads as the capital И and 4-6 1-3-4 as the capital М (not the Ukrainian І and the micro sign); 1-3-4-5 1-2-3-5 2-5-6 is № only at the start of a word, inside a word н, р and a full stop ("БНР."). 18 December 2026.
- `tables/sr-g1-guven.ctb`, `tables/sr-g1-cyrl-guven.ctb` and `tables/sr-g1-guven-common.cti`: Serbian uncontracted, Latin and Cyrillic script; written for Güven Braille Klavye. The Latin table includes Liblouis 3.40.0's `sr-g1.ctb` unchanged; the Cyrillic table takes the parts of that table with the Cyrillic letters first, so a cell the two alphabets share reads back as the Cyrillic letter (1-2-6 љ). The rules in the shared file read back both parentheses (2-3-5-6; closing after a letter, a number or a sentence's final mark), the quotation marks „ and “, "o," inside a word, and the hyphen and the plus sign inside a number; in the Cyrillic table the eight special words `sr-common.cti` writes in Latin letters read back in Cyrillic ("танјуг"). 18 and 19 December 2026.
- `tables/it-g1-guven.utb`: Italian uncontracted; written for Güven Braille Klavye. It includes Liblouis 3.40.0's `it-it-comp6.utb` (unchanged in this repository). In back-translation it reads the apostrophe at the end of a word, ì at the end of a word, the slash between two letters, capital accented letters, the percent sign and punctuation after a number; following Codice Braille Italiano (Biblioteca Italiana per i Ciechi) it also reads per mille, degrees, minutes and seconds, ordinal numbers and simple fractions. 19 December 2026.
- `tables/pt-g1-guven.utb`: Portuguese uncontracted; written for Güven Braille Klavye. It includes Liblouis 3.40.0's `pt-pt-g1.utb` (unchanged in this repository). It corrects back-translation following Grafia Braille para a Língua Portuguesa, 2018 edition (Ministério da Educação, Brazil): the thousands separator inside a number, ordinal numbers in the lower cells, greater than, minutes, seconds and inches, the apostrophe after d' at the start of a word and in Sant', simple parentheses and square brackets around a number, the compound parenthesis opening inside a word, single and angle quotation marks, the dash, &, versus, arrows, bullets, ★, †, ¥, § and the plus sign before a number; a capital word goes on after a hyphen and an apostrophe. 19 December 2026.
- `tables/hi-g1-guven.utb`: Hindi uncontracted; written for Güven Braille Klavye. It includes Liblouis 3.40.0's `hi-in-g1.utb`, `devanagari.cti` and `en-in-g1.ctb` (unchanged in this repository). It corrects back-translation following Bharati Braille 2.1 (NIEPVD, July 2026): 6 after a letter is the visarga, 3-5-6 at the end of a word is झ and the closing quotation mark in a word opened by a quotation mark, the dash, the ellipsis, the danda and double danda, the colon, ऋ at the start of a word, and digits are international digits; where English signs clash with Hindi letters (भत, ंदग, ीई) the letters are read. In forward translation र् is written before its consonant ("भर्ती"). 20 December 2026.
- `tables/en-us-g3-guven.ctb` and `tables/en-us-g3-guven-*.cti`: English U.S. Grade 3; the rules of Nalin Sathyan's `en-us-g3-abk.ctb` (copyright 2019-2020 IBus-Braille Development Team, https://github.com/zendalona/libbraille-input), used with the author's written permission of 1 November 2026, on top of `en-us-g2.ctb`, with Güven's back-translation corrections. 9 August and 1 November 2026.

All other source files and tables are identical to Liblouis 3.40.0. `liblouis/config.h` and `liblouis/liblouis.h` are generated by Liblouis's configure step.

Build with the Android NDK: `ndk-build NDK_PROJECT_PATH=. APP_BUILD_SCRIPT=Android.mk`, which produces `liblouis.so`. A `liblouis.so` you build yourself can replace the app's as long as it keeps the same interface.

For iPhone and iPad, on a Mac with Xcode: `./build-apple.sh`, which produces `build/apple/Liblouis.xcframework` with a separate dynamic `Liblouis.framework` for iPhone and iPad, the iOS simulator and the Mac. Güven Braille Klavye on iPhone and iPad loads Liblouis as this library, apart from the app's own code.

Credits: the authors of Liblouis are listed in `AUTHORS`; the authors of each table are named at its start. The tables written for Güven Braille Klavye and Güven's changes to Liblouis tables are copyright Semih Güven (Güven Apps), named in each file as `Copyright (C) 2026 Semih Güven (Güven Apps)`, and distributed under the same license (LGPL 2.1 or later).

# AirQuality App

Aplikasi pemantauan kualitas udara berbasis Flutter yang menampilkan Air
Quality Index (AQI), kategori kualitas udara, serta konsentrasi berbagai
polutan berdasarkan kota yang dipilih. Data kualitas udara diperoleh
melalui **Open-Meteo Air Quality API**.

> **Tugas Mata Kuliah Pemrograman Mobile**\
> Project ini dibuat untuk memenuhi tugas mata kuliah **Pemrograman
> Mobile**.
>
> **Nama:** Muh. Nadhiftamma Ayatilla\
> **NIM:** D121241017

---

## Deskripsi Aplikasi

AirQuality App membantu pengguna melihat informasi kualitas udara pada
suatu kota. Pengguna dapat mencari kota, melihat nilai AQI beserta
kategorinya, dan memantau konsentrasi beberapa polutan.

## Fitur

- Menampilkan informasi kualitas udara untuk kota default, Makassar.
- Mencari informasi kualitas udara berdasarkan nama kota.
- Menampilkan nilai Air Quality Index (AQI) dan kategori kualitas
  udara.
- Menampilkan konsentrasi polutan:
  - PM2.5
  - PM10
  - CO
  - NO₂
  - SO₂
  - O₃
- Memperbarui data melalui tombol refresh.
- Menampilkan pesan ketika data gagal diperoleh.

## Teknologi

- **Flutter** --- framework pengembangan aplikasi.
- **Dart** --- bahasa pemrograman.
- **Open-Meteo Air Quality API** --- sumber data kualitas udara.
- **Open-Meteo Geocoding API** --- pencarian koordinat berdasarkan
  nama kota.

## Menjalankan Project

Pastikan Flutter SDK sudah terpasang. Kemudian:

1.  Clone repository:

    ```bash
    git clone <URL_REPOSITORY>
    ```

2.  Masuk ke direktori project:

    ```bash
    cd app_cuaca_nadhif
    ```

3.  Unduh dependency:

    ```bash
    flutter pub get
    ```

4.  Jalankan aplikasi di Chrome:

    ```bash
    flutter run -d chrome
    ```

    Atau jalankan pada perangkat/emulator yang didukung:

    ```bash
    flutter run
    ```

## Pemeriksaan Project

Untuk memeriksa kode dan menjalankan pengujian widget:

```bash
flutter analyze
flutter test
```

## Sumber Data

Data kualitas udara diambil dari [Open-Meteo](https://open-meteo.com/),
melalui Air Quality API. Informasi lokasi kota diperoleh menggunakan
Geocoding API Open-Meteo.

## Identitas Tugas

Keterangan Informasi

---

Mata Kuliah Pemrograman Mobile
Nama Muh. Nadhiftamma Ayatilla
NIM D121241017
Nama Project AirQuality App

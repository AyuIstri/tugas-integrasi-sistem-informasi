# Integrasi Sistem Informasi — Laravel (REST, GraphQL, Webhook Midtrans)

## Menjalankan
```bash
composer install
cp .env.example .env && php artisan key:generate
touch database/integrasi_mahasiswa.sqlite
php artisan migrate:fresh --seed
php artisan serve                      # http://127.0.0.1:8000
php artisan route:list --path=api/v1
```
- REST: `/api/v1/mahasiswa` · GraphQL: `POST /graphql` · Webhook: `POST /api/webhooks/midtrans`
- Postman: import `postman/integrasi-sistem-informasi.postman_collection.json`.
- Bab 3: isi `MIDTRANS_SERVER_KEY` di `.env` (jangan di-commit), jalankan `ngrok http 8000`, dan isi Payment Notification URL di dashboard Midtrans Sandbox dengan `https://<ngrok>/api/webhooks/midtrans`.

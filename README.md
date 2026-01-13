# Instagram Analytics - dbt Project

## Overview

Project untuk menghitung jumlah tindakan unlike, unsave, uncomment dan unshare per postingan.

## Metric

**Deskripsi**: Menghitung jumlah tindakan unlike, unsave, uncomment dan unshare per postingan dengan kolom
- id ,created_time, user_id, media_type, media_product_type, unengagements

## Current Content Unengagement Table
(assets/unengagement.png)

## Key Features

- **3-tier architecture**: staging, intermediate, mart
- **Window functions** untuk tracking perubahan metrik dari waktu ke waktu
- **Aggregation** untuk menghitung total unengagement per konten

## Sample Queries
```sql
SELECT *
FROM analytics.mart_current_content_unengagement
WHERE unengagements <> 0;

```

## License

This project is created for technical assessment purposes only.

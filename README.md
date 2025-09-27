# Database Recovery Tool

Công cụ phục hồi database MySQL/MariaDB từ các file backup `.ibd` và schema SQL.

## Cấu trúc thư mục

```
sv-recover/
├── backup/           # Chứa các file .ibd từ /var/lib/mysql
├── schema/           # Chứa các file .sql schema
│   └── {database_name}/
│       ├── table1.sql
│       ├── table2.sql
│       └── ...
├── new/              # Thư mục trống để mount data
├── conf.d/           # Cấu hình MySQL
├── docker-compose.yml
├── start.sh
├── recover_table.sh
└── README.md
```

## Hướng dẫn sử dụng

### Bước 1: Chuẩn bị dữ liệu backup

1. **Copy folder `/var/lib/mysql` từ server cần recover:**
   ```bash
   # Trên server gốc
   sudo cp -r /var/lib/mysql /path/to/backup/mysql_backup
   
   # Hoặc nếu đã có sẵn, copy vào thư mục backup/
   cp -r /path/to/mysql_backup/* ./backup/
   ```

2. **Tạo cấu trúc thư mục cho database cần recover:**
   ```bash
   # Tạo thư mục cho từng database
   mkdir -p schema/{database_name}
   
   # Ví dụ:
   mkdir -p schema/ctms@002dprod@002dclient@002d1
   mkdir -p schema/cms@002dhpartners
   ```

### Bước 2: Tạo file schema SQL

3. **Tạo các file `.sql` chứa CREATE TABLE statement:**
   ```bash
   # Tạo file schema cho từng table
   # Ví dụ: schema/ctms@002dprod@002dclient@002d1/ctms_contract.sql
   ```

   **Nội dung file schema phải chứa:**
   ```sql
   CREATE TABLE `table_name` (
     `id` varchar(255) NOT NULL,
     `column1` varchar(255) DEFAULT NULL,
     -- ... các column khác
     PRIMARY KEY (`id`)
   ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
   ```

   **Lưu ý quan trọng:**
   - Chỉ sử dụng PRIMARY KEY, không dùng secondary indexes
   - Không sử dụng CHECK constraints
   - Đảm bảo charset/collation nhất quán
   - Loại bỏ các column trùng lặp hoặc không hợp lệ

### Bước 3: Khởi động hệ thống

4. **Dọn dẹp và khởi động:**
   ```bash
   # Dọn dẹp thư mục new và Khởi động container
   sudo rm -rf new/* && ./start.sh


   ```



### Bước 4: Phục hồi từng table

5. **Chạy lệnh phục hồi cho từng table:**
   ```bash
   # Cú pháp
   docker-compose exec db recover_table.sh {database_folder_name} {table_name}
   
   # Ví dụ:
   docker-compose exec db recover_table.sh ctms@002dprod@002dclient@002d1 ctms_contract
   docker-compose exec db recover_table.sh ctms@002dprod@002dclient@002d1 users
   docker-compose exec db recover_table.sh cms@002dhpartners articles
   ```

## Ví dụ thực tế

### Phục hồi database `ctms@002dprod@002dclient@002d1`:

```bash
# 1. Tạo thư mục schema
mkdir -p schema/ctms@002dprod@002dclient@002d1

# 2. Tạo file schema cho table ctms_contract
cat > schema/ctms@002dprod@002dclient@002d1/ctms_contract.sql << 'EOF'
CREATE TABLE `ctms_contract` (
  `id` varchar(255) NOT NULL,
  `order_number` bigint(20) unsigned DEFAULT NULL,
  `contract_no` varchar(255) DEFAULT NULL,
  -- ... các column khác
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
EOF

# 3. Khởi động hệ thống
sudo rm -rf new/* && ./start.sh

# 4. Phục hồi table
docker-compose exec db recover_table.sh ctms@002dprod@002dclient@002d1 ctms_contract
```

## Xử lý lỗi thường gặp

### Lỗi 1034: Index corrupt
- **Nguyên nhân:** Schema có secondary indexes hoặc constraints không hợp lệ
- **Giải pháp:** Loại bỏ tất cả secondary indexes, chỉ giữ PRIMARY KEY

### Lỗi 1815: Missing .cfg file
- **Nguyên nhân:** Table có secondary indexes cần file .cfg
- **Giải pháp:** Đơn giản hóa schema, chỉ dùng PRIMARY KEY

### Lỗi charset/collation
- **Nguyên nhân:** Xung đột charset giữa các column
- **Giải pháp:** Sử dụng charset/collation nhất quán cho toàn bộ table

## Kiểm tra kết quả

Sau khi phục hồi thành công, kiểm tra dữ liệu:

```bash
# Kết nối vào database
docker-compose exec db mariadb -u root -p'root' recover

# Kiểm tra table đã được tạo
SHOW TABLES;

# Kiểm tra dữ liệu
SELECT COUNT(*) FROM table_name;
SELECT * FROM table_name LIMIT 10;
```

## Lưu ý quan trọng

1. **Backup trước khi phục hồi:** Luôn backup dữ liệu hiện tại trước khi thực hiện
2. **Kiểm tra schema:** Đảm bảo file .sql schema chính xác và đơn giản
3. **Thứ tự phục hồi:** Phục hồi các table không có foreign key trước
4. **Quyền file:** Đảm bảo file .ibd có quyền đọc phù hợp
5. **Version compatibility:** Sử dụng phiên bản MariaDB tương thích với dữ liệu gốc

## Troubleshooting

### Container không khởi động được
```bash
# Kiểm tra log
docker-compose logs db

# Kiểm tra quyền thư mục
ls -la new/
ls -la backup/
```

### Table không import được
```bash
# Kiểm tra file .ibd có tồn tại
ls -la backup/{database_name}/{table_name}.ibd

# Kiểm tra schema file
cat schema/{database_name}/{table_name}.sql
```

### Dữ liệu bị lỗi sau khi import
```bash
# Kiểm tra integrity
docker-compose exec db mariadb -u root -p'root' recover -e "CHECK TABLE table_name;"

# Repair nếu cần
docker-compose exec db mariadb -u root -p'root' recover -e "REPAIR TABLE table_name;"
```

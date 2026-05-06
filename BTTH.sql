-- BÀI TOÁN: MÀN HÌNH "QUYỀN LỰC" - ĐIỀU TRA ĐƠN HÀNG
-- 1. BẪY LOGIC (AND / OR)

-- Trong SQL: AND có độ ưu tiên cao hơn OR
-- Nếu không dùng ngoặc (), điều kiện sẽ bị hiểu sai

-- Ví dụ sai:
--   A AND B AND C OR D
-- SQL hiểu là:
--  (A AND B AND C) OR D
-- Chỉ cần D đúng → toàn bộ bản ghi được chọn
-- Dẫn đến:
    -- Lọt đơn CANCELLED ❌
    -- Lọt đơn > 5.000.000 ❌

-- GIẢI PHÁP:
-- Dùng ngoặc để khóa logic:
--   AND (C OR D)

-- 2. PHÂN TRANG (PAGINATION)

-- Công thức:
-- OFFSET = (Page - 1) * PageSize

-- Ví dụ:
-- Page = 3, PageSize = 20
--  OFFSET = (3 - 1) * 20 = 40


-- VALIDATE BACKEND:

-- IF Page <= 0 THEN
-- Page = 1
-- ENDIF

-- IF PageSize <= 0 THEN
-- PageSize = 20
-- ENDIF

-- Tránh OFFSET âm hoặc lỗi query


-- 3. NGHIỆP VỤ

-- total_amount: 2.000.000 → 5.000.000
-- status != 'CANCELLED'
-- (note chứa "gấp" OR user_id IS NULL)
-- Alert_Level:
--    > 4.000.000 → 'Nguy hiểm'
--    còn lại → 'Bình thường'
-- Sắp xếp: giá cao → thấp
-- Trang 3 (LIMIT 20, OFFSET 40)

-- 4. SQL HOÀN CHỈNH
SELECT
    order_id,
    total_amount,
    status,
    note,
    user_id,
    CASE
        WHEN total_amount > 4000000 THEN 'Nguy hiểm'
        ELSE 'Bình thường'
    END AS Alert_Level
FROM Orders
WHERE 
    total_amount BETWEEN 2000000 AND 5000000
    AND status != 'CANCELLED'
    AND (
        note LIKE '%gấp%'
        OR user_id IS NULL
    )
ORDER BY total_amount DESC
LIMIT 20 OFFSET 40;

-- KẾT LUẬN

-- Luôn dùng () khi có AND + OR
-- Luôn validate input từ Backend
-- LIMIT phải đi với ORDER BY
-- Query cần rõ ràng, deterministic, không phụ thuộc may rủi

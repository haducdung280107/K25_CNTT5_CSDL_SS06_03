SELECT 
    user_id,
    COUNT(*) AS total_bookings,
    SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) AS cancelled_bookings
FROM 
    bookings
GROUP BY 
    user_id
HAVING 
    COUNT(*) >= 10 
    AND SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) > 5;
    
    /*
Thiết kế I/O & Luồng:    
TỔNG SỐ ĐƠN: COUNT(*) ĐẾM MỌI BẢN GHI
SỐ ĐƠN HUY : DÙNG CASE WHEN LỒNG VÀO HÀM SUM
=> NẾU GÁN KHI TRẠNG THÁI 'CANCELLED' THÌ =1 KHÁC THÌ =0.
DÙNG SUM TÍNH TỔNG SỐ LẦN LÀ 1 SẼ RA SỐ ĐƠN HUỶ.
    */
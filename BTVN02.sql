CREATE DATABASE  session05_sql;
USE session05_sql;

CREATE TABLE Restaurants (
    id INT PRIMARY KEY,
    restaurant_name VARCHAR(100),
    district VARCHAR(50),
    address VARCHAR(255),
    rating DECIMAL(2, 1),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

/* PHÂN TÍCH
	máy tính: "Lấy 5 quán bất kỳ" (LIMIT 5) mà không bảo "Lấy quán mới" (ORDER BY).
	Kết quả: danh sách 5 quán này lại hiển thị ngẫu nhiên các quán từ tít năm ngoái,
	không cố định và không phải là quán mới nhất.
*/

-- THỰC THI 
SELECT restaurant_name, created_at
FROM Restaurants
ORDER BY created_at DESC -- Xếp hàng: Quán mới nhất đứng đầu, quán cũ đứng sau
LIMIT 5;
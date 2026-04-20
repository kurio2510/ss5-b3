-- Thiết kế I/O & Luồng xử lý (Backend):
-- Input
-- min_trust_score (lấy từ config hệ thống)
-- (Ngầm định) trạng thái tài xế = 'AVAILABLE'
-- Output
-- Danh sách tài xế:
-- thỏa mãn điều kiện lọc
-- đã được sắp xếp đúng thứ tự ưu tiên

--  logic (if/else ở tầng Backend):
-- kiểm tra tham số truyền vào có phải số hay không nếu không phải số mà là null, undefined hoặc string thì nó phải chặn ngay
-- hoặc cảnh báo lỗi phải chuyên đổi
-- sử dụng if nếu điểm tín nhiệm < 0 và vượt quá 100
-- nếu muốn an toàn hơn ta có phải báo log cho admin và ngầm tự động cho nó mặc định là 1 số nào đấy nó hợp lý ví dụ như là 80

SELECT driver_id, driver_name, status, trust_score, distance_km FROM Drivers
WHERE status = 'AVAILABLE' AND trust_score >= :min_trust_score 
ORDER BY distance_km ASC, trust_score DESC;
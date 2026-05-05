-- Giải pháp 1: Sử dụng liên tiếp các toán tử = kết hợp với logic OR
-- ưu điểm: dễ đọc, rõ ràng, dễ thêm điều kiện, nhược: dài dòng, tối ưu kém, hiệu năng trung bình
-- Giải pháp 2: Sử dụng toán tử tập hợp IN (...)
-- ưu điểm: dễ đọc, rõ ràng, dễ bảo trì, dễ thêm điều kiện, tối ưu tốt, hiệu năng tốt nhược

-- 						gp1       					        								gp2
-- code sạch			dễ hiểu khi dk ít, dài dòng 									ngắn gọn, dễ đọc
-- khả năng mở rộng 	kém linh hoạt													rất linh hoạt
-- hiệu năng			khó tối ưu, hiệu năng tương đương nếu trường hợp đơn giản 		tương đương, tối ưu hơn khi sl lớn

-- xử lý bẫy
-- nếu gửi đến là mảng rỗng thì không gọi SQL như bình thường được
-- list_reason
-- if list_reason là empty
-- không thực hiện truy vấn SQL tránh báo lỗi in()
-- trả ds rỗng
-- else
-- SQL với dk reason in()

select * from orders 
where reason in ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');
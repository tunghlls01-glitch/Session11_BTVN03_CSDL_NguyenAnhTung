/*
INPUT: tổng chi phí, diện bệnh nhân ( dùng IN total_cost và patient_type)
OUTPUT: số tiền phải trả cuối cùng và trạng tháí (dùng OUT final_amount và OUT message)
triển khai:
=check total_cost < 0 
-tính toán
1. diện BHYT hỗ trợ 80% bệnh nhân trả 20% (final = total_cost * 0.2)
2. diện VIP giảm 10% (final = total_cost * 0.9)
3. diện thương đóng 100% (final = total_cost)
- thông báo (message)
*/
USE ss11_btvn01;
DELIMITER $$
CREATE PROCEDURE cashier(IN total_cost DECIMAL(18,2), IN patient_type VARCHAR(50), OUT final_amount DECIMAL(18,2), OUT message VARCHAR(225))
BEGIN
	DECLARE final DECIMAL(18,2); 
	-- check điều kiện
    IF total_cost < 0 THEN
		SET final_amount = 0;
		SET message = 'Chi phí không hợp lệ';
	ELSE 
		-- bệnh nhân diện BHYT
        IF patient_type = 'BHYT' THEN
			SET final = total_cost * 0.2;
		ELSEIF patient_type = 'VIP' THEN
			SET final = total_cost * 0.9;
		ELSE
			SET final = total_cost;
		END IF;
        SET final_amount = final;
		SET message = "Đã tính toán xong";
    END IF;
END $$
DELIMITER ;

-- kiêm tra 
CALL cashier(100, 'BHYT', @final_amount, @message);
SELECT @final_amount, @message;
CALL cashier(-100, 'BHYT', @final_amount, @message);
SELECT @final_amount, @message;
CALL cashier(100, 'VIP', @final_amount, @message);
SELECT @final_amount, @message;
CALL cashier(100, 'THUONG', @final_amount, @message);
SELECT @final_amount, @message;
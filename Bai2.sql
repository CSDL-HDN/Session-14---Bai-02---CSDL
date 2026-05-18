USE rikkeiclinicdb;

-- Đoạn code này không có sai cú pháp, chỉ bị nếu đoạn code giải phóng giường cũ chạy mà gán giường mới bị lỗi thì sẽ gây mất tích bệnh nhân ở giường cũ và mới
DELIMITER //
CREATE PROCEDURE TransferBed (IN p_patient_id INT, IN p_new_bed_id INT)
BEGIN
-- Thao tac 1: Giai giuong giuong cu
	UPDATE Beds SET patient_id = NULL WHERE patient_id = p_patient_id;
-- Thao tac 2: Gan giuong moi cho benh nhan moi
    UPDATE Beds SET patient_id = p_patient_id WHERE bed_id = p_new_bed_id;
END //
DELIMITER ;


DROP PROCEDURE TranferBed;

-- Bổ sung thêm transaction và rollback khi thực hiện đoạn code nào đó lỗi
DELIMITER //
CREATE PROCEDURE TransferBed (IN p_patient_id INT, IN p_new_bed_id INT)
BEGIN
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN 
		ROLLBACK;
	END;
    
    START TRANSACTION;
-- Thao tac 1: Giai giuong giuong cu
	UPDATE Beds SET patient_id = NULL WHERE patient_id = p_patient_id;
-- Thao tac 2: Gan giuong moi cho benh nhan moi
    UPDATE Beds SET patient_id = p_patient_id WHERE bed_id = p_new_bed_id;
    COMMIT;
END //
DELIMITER ;
CALL TransferBed (3,101);
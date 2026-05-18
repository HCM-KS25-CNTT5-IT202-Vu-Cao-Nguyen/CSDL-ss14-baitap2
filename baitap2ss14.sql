-- Phan A

-- Sự việc trên vi phạm tính chất Atomicity(Nguyên tử) trong ACID

-- Một Transaction phải đảm bảo nguyên tắc “all or nothing” toàn bộ thao tác thành công, hoặc toàn bộ bị hoàn tác.


-- Phan B

DROP PROCEDURE IF EXISTS TransferBed;

DELIMITER //

CREATE PROCEDURE TransferBed(
    IN p_patient_id INT,
    IN p_new_bed_id INT
)
BEGIN

    -- Nếu có lỗi xảy ra -> rollback toàn bộ
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
    END;

    START TRANSACTION;

        -- Bước 1: Giải phóng giường cũ
        UPDATE Beds
        SET patient_id = NULL
        WHERE patient_id = p_patient_id;

        -- Bước 2: Gán bệnh nhân vào giường mới
        UPDATE Beds
        SET patient_id = p_patient_id
        WHERE bed_id = p_new_bed_id;

    -- Nếu mọi thứ thành công -> lưu thay đổi
    COMMIT;

END //

DELIMITER ;
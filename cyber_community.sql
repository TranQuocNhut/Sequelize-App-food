-- Phim tat
-- Thuc thi cau lenh: ctrl + enter (win)
-- Reload du lieu: ctrl + R (win) 

-- Tao database
CREATE DATABASE IF NOT EXISTS demo_2;

CREATE DATABASE IF NOT EXISTS cyber_community;

-- Xoa database
DROP DATABASE IF EXISTS demo_1;

DROP DATABASE IF EXISTS demo_2;

-- Table
CREATE TABLE `User` (
	`id` INT PRIMARY KEY AUTO_INCREMENT,
	`email` VARCHAR(255),
	`fullName` VARCHAR(255),
	`avatar` TEXT,
	`age` INT,
	`totpSecret` VARCHAR(255),
	`googleId` VARCHAR(255)
)

-- Doi ten TABLE
RENAME TABLE `User` TO `Users`

RENAME TABLE `foods` TO `Foods`

-- Xoa cot
ALTER TABLE `Users`
DROP COLUMN `age`

--Them cot (sai nhieu)
ALTER TABLE `Users`
ADD COLUMN `password` VARCHAR(255)

-- Rang buoc
-- DEFAULT: Dat gia tri mac dinh cho mot cot neu khong co gia tri
-- NOT NULL UNIQUE: khong duoc null, phai duy nhat
-- PRIMARY KEY: la su ket hop cua NOT NULL va UNIQUE
-- 1 Table chi co 1 PRIMARY KEY
-- 1 PRYMARY KEY co the gom nhieu cot

CREATE TABLE `foods` (
	`id` INT PRIMARY KEY AUTO_INCREMENT,
	`name` VARCHAR(255),
	`description` VARCHAR(255) DEFAULT "Chua co thong tin"
)


ALTER TABLE `Users`
MODIFY `email` VARCHAR(255) NOT NULL UNIQUE

INSERT INTO `Users`(`email`, `fullName`) VALUES
					("A@gmail.com", "nguyen van A"),
					("B@gmail.com", "nguyen van B"),
					("C@gmail.com", "nguyen van C"),
					("D@gmail.com", "nguyen van D"),
					("E@gmail.com", "nguyen van E")


INSERT INTO `Foods` (`name`, `description`) VALUES
					("goi ga", "duoc lam tu ga"),
					("goi vit", "duoc lam tu vit"),
					("goi ca", "duoc lam tu ca"),
					("goi heo", "duoc lam tu heo")

-- Lenh hay sai khi xay dung chuc nang, muon hoi phuc lai ban dau (reset)
SET FOREIGN_KEY_CHECK = 0
TRUNCATE TABLE `Users`
SET FOREIGN_KEY_CHECK = 1

-- Kiem tra version
SELECT VERSION()

SELECT *
FROM `Users`
WHERE `id` = 5

SELECT `id`, `email`, `fullName`, `avatar`
FROM `Users`
WHERE `id` = 5

SELECT `id`, `email`, `fullName`, `avatar` AS "hinh anh"
FROM `Users`
WHERE `id` = 5

CREATE TABLE `Orders` (
	`id` INT PRIMARY KEY AUTO_INCREMENT,
	
	`userId` INT,
	`foodId` INT,
	
	FOREIGN KEY (`userId`) REFERENCES `Users`(`id`),
	FOREIGN KEY (`foodId`) REFERENCES `Foods`(`id`)
)

-- ONE to ONE: mot hang o bang A se chi lien ket voi mot hang o bang B, va nguoc lai
-- ONE to MANY: mot hang o bang A co the lien ket voi nhieu hang o bang B
-- MANY to MANY: nhieu hang o bang A co the lien ket voi nhieu hang o bang B, va nguoc lai

-- Khi nguoi dung mua hang
INSERT INTO `Orders` (`userId`, `foodId`) VALUES 
					(1, 2),
					(3, 1),
					(2, 5),
					(1, 3),
					(3, 2)

-- INNER JOIN: su dung khi can lay them du lieu
SELECT * 
FROM `Orders`
INNER JOIN `Users` ON `Orders`.`userId` = `Users`.`id`
INNER JOIN `Foods` ON `Orders`.`foodId` = `Foods`.`id`

-- LEFT JOIN / RIGHT JOIN: tim kiem nguoi chua hanh dong
SELECT *
FROM `Orders`
RIGHT JOIN `Users` ON `Orders`.`userId` = `Users`.`id`
WHERE `Orders`.`userId` IS NULL AND `Orders`.`userId` IS NULL 

-- CROSS JOIN 
SELECT *
FROM `Orders`
CROSS JOIN `Users`

-- Giai bai tap

-- Tim nguoi da dat hang nhieu nhat.
-- Phan tich: 
	-- Co phat sinh mua hang thi moi xuat hien trong bang orders
	-- GROUP BY: Nhom nhung user giong nhau lai roi dem ho xuat hien bao nhieu lan
		-- COUNT(), MAX(), MIN(), AVERAGE()
	-- ORDER BY: Sap xep giam dan, nguoi xuat hien nhieu nhat o tren cung
	-- LIMIT 1, lay nguoi dau tien => done
	
-- Buoc 1: Lay tat ca bang Orders
SELECT *
FROM `Orders`

-- Buoc 2: Lay them du lieu user
SELECT *
FROM `Orders`
INNER JOIN `Users` ON `Orders`.`userId` = `Users`.`id`

-- Buoc 2: GROUP BY: Thong ke
SELECT *
FROM `Orders`
INNER JOIN `Users` ON `Orders`.`userId` = `Users`.`id`
GROUP BY `userId`

-- Loi: Query 1: Expression #1 of SELECT list is not in GROUP BY clause and contains nonaggregated column 'cyber_community.Orders.id' which is not functionally dependent on columns in GROUP BY clause; this is incompatible with sql_mode=only_full_group_by

-- Buoc 4:
SELECT `userId`, `id`, `email`, `fullName`
FROM `Orders`
INNER JOIN `Users` ON `Orders`.`userId` = `Users`.`id`
GROUP BY `userId`

-- Loi: Query 1: Column 'id' in field list is ambiguous

-- Buoc 5: Chi dinh ro cot id cua bang Users
SELECT `userId`, `Users`.`id`, `email`, `fullName`
FROM `Orders`
INNER JOIN `Users` ON `Orders`.`userId` = `Users`.`id`
GROUP BY `userId`

-- Buoc 6: Thong ke so luong nhom duoc COUNT()
SELECT COUNT(`userId`) AS `So lan mua hang`, `Users`.`id`, `email`, `fullName`
FROM `Orders`
INNER JOIN `Users` ON `Orders`.`userId` = `Users`.`id`
GROUP BY `userId`

-- Buoc 7: ORDER BY (ASC: tang dan / DESC: giam dan) - Sap xep tu lon toi be
SELECT COUNT(`userId`) AS `So lan mua hang`, `Users`.`id`, `email`, `fullName`
FROM `Orders`
INNER JOIN `Users` ON `Orders`.`userId` = `Users`.`id`
GROUP BY `userId`
ORDER BY `So lan mua hang` DESC

-- Buoc 8: Lay nguoi dau tien 
SELECT COUNT(`userId`) AS `So lan mua hang`, `Users`.`id`, `email`, `fullName`
FROM `Orders`
INNER JOIN `Users` ON `Orders`.`userId` = `Users`.`id`
GROUP BY `userId`
ORDER BY `So lan mua hang` DESC
LIMIT 1 -- Dung trong phan trang


-- TEMPLATE TABLE 
-- Chi de lam mau, khong tao

CREATE TABLE IF NOT EXISTS `TABLE TEMPLATE` (
	`id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	-- mac dinh luon luon co
	-- mac dinh luon luon co
	`deletedBy`INT NOT NULL DEFAULT 0,
	`isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
	`deletedAt` TIMESTAMP NULL DEFAULT NULL,
	`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE
CURRENT_TIMESTAMP
);

-- TIMESTAMP: so luong luu tru toi 2050
CREATE TABLE IF NOT EXISTS `Articles` (
	`id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	-- mac dinh luon luon co
	
	`title` VARCHAR(255),
	`content` TEXT,
	`imageUrl` VARCHAR(255),
	`views` INT NOT NULL DEFAULT 0,
	`userId` INT,
	 
	 FOREIGN KEY (`userId`) REFERENCES `Users`(`id`),
	
	
	-- mac dinh luon luon co
	`deletedBy`INT NOT NULL DEFAULT 0,
	`isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
	`deletedAt` TIMESTAMP NULL DEFAULT NULL,
	`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE
CURRENT_TIMESTAMP
);


CREATE TABLE IF NOT EXISTS `Users`(
	`id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	-- mac dinh luon luon co
	
	`email` VARCHAR(255) NOT NULL UNIQUE,
	`fullName` VARCHAR(255),
	`avatar` TEXT,
	`age` INT,
	`totpSecret` VARCHAR(255),
	`googleId` VARCHAR(255),
	
	-- mac dinh luon luon co
	`deletedBy`INT NOT NULL DEFAULT 0,
	`isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
	`deletedAt` TIMESTAMP NULL DEFAULT NULL,
	`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE
CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS `Orders` (
	`id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	-- mac dinh luon luon co
	
	`userId` INT,
	`foodId` INT,
	
	FOREIGN KEY (`userId`) REFERENCES `Users`(`id`),
	FOREIGN KEY (`foodId`) REFERENCES `Foods`(`id`),
	
	-- mac dinh luon luon co
	`deletedBy`INT NOT NULL DEFAULT 0,
	`isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
	`deletedAt` TIMESTAMP NULL DEFAULT NULL,
	`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE
CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS `Foods` (
	`id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	-- mac dinh luon luon co
	
	`name` VARCHAR(255),
	`description` VARCHAR(255) DEFAULT "Chua co thong tin",
	
	-- mac dinh luon luon co
	`deletedBy`INT NOT NULL DEFAULT 0,
	`isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
	`deletedAt` TIMESTAMP NULL DEFAULT NULL,
	`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE
CURRENT_TIMESTAMP
);

INSERT INTO `Users` (`email`, `fullName`) VALUES 
					("example@gmail.com", "example")
					
INSERT INTO `Articles` (
    `content`,
    `imageUrl`,
    `views`,
    `userId`,
    `createdAt`,
    `updatedAt`
)
VALUES
    (
        'Content about learning NextJS...',
        'https://picsum.photos/seed/1/600/400',
        15,
        1,
        '2024-01-01 08:00:00',
        '2024-01-01 08:00:00'
    ),
    (
        'Content about mastering React Query...',
        'https://picsum.photos/seed/2/600/400',
        32,
        1,
        '2024-01-02 09:00:00',
        '2024-01-02 09:00:00'
    ),
    (
        'Content about JavaScript tips...',
        'https://picsum.photos/seed/3/600/400',
        45,
        1,
        '2024-01-03 10:00:00',
        '2024-01-03 10:00:00'
    ),
    (
        'Comparison content...',
        'https://picsum.photos/seed/4/600/400',
        27,
        1,
        '2024-01-04 11:00:00',
        '2024-01-04 11:00:00'
    ),
    (
        'Content about TypeScript...',
        'https://picsum.photos/seed/5/600/400',
        12,
        1,
        '2024-01-05 12:00:00',
        '2024-01-05 12:00:00'
    ),
    (
        'Content about SQL joins...',
        'https://picsum.photos/seed/6/600/400',
        8,
        1,
        '2024-01-06 13:00:00',
        '2024-01-06 13:00:00'
    ),
    (
        'Extensions content...',
        'https://picsum.photos/seed/7/600/400',
        60,
        1,
        '2024-01-07 14:00:00',
        '2024-01-07 14:00:00'
    ),
    (
        'Content about React optimization...',
        'https://picsum.photos/seed/8/600/400',
        33,
        1,
        '2024-01-08 15:00:00',
        '2024-01-08 15:00:00'
    ),
    (
        'Content about API design...',
        'https://picsum.photos/seed/9/600/400',
        18,
        1,
        '2024-01-09 16:00:00',
        '2024-01-09 16:00:00'
    ),
    (
        'Predictions about web development...',
        'https://picsum.photos/seed/10/600/400',
        21,
        1,
        '2024-01-10 17:00:00',
        '2024-01-10 17:00:00'
    );

-- 1. Tạo bảng Nhà hàng (Restaurants)
CREATE TABLE IF NOT EXISTS `Restaurants` (
	`id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	
	`name` VARCHAR(255),
	`image` VARCHAR(255),
	`description` TEXT,
	
	-- Các cột mặc định theo template của bạn
	`deletedBy`INT NOT NULL DEFAULT 0,
	`isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
	`deletedAt` TIMESTAMP NULL DEFAULT NULL,
	`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
			
-- 2. Tạo bảng Like_res (Người dùng thích Nhà hàng)
CREATE TABLE IF NOT EXISTS `Like_res` (
    `userId` INT,
    `resId` INT,
    `dateLike` DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    PRIMARY KEY (`userId`, `resId`),
    
    FOREIGN KEY (`userId`) REFERENCES `Users`(`id`),
    FOREIGN KEY (`resId`) REFERENCES `Restaurants`(`id`)
);

-- 3. Tạo bảng Rate_res (Người dùng đánh giá Nhà hàng)
CREATE TABLE IF NOT EXISTS `Rate_res` (
    `userId` INT,
    `resId` INT,
    `amount` INT, 
    `dateRate` DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    PRIMARY KEY (`userId`, `resId`),
    
    FOREIGN KEY (`userId`) REFERENCES `Users`(`id`),
    FOREIGN KEY (`resId`) REFERENCES `Restaurants`(`id`)
);




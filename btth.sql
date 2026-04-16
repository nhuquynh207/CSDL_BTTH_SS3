
CREATE TABLE product(
    pro_id CHAR(3) PRIMARY KEY,
    pro_name VARCHAR(100) NOT NULL UNIQUE,
    pro_size ENUM('S','M','L','XL'),
    pro_price DECIMAL(10,2) NOT NULL CHECK(pro_price > 0)
);

insert into product(pro_id,pro_name,pro_size,pro_price)
value ('P01',' Áo sơ mi trắng','L', 250000),
	  ('P02', 'Quần Jean xanh','M', 450000),
      ('P03', 'Áo thun Basic','XL', 150000);

UPDATE product
SET pro_price = 400000
WHERE pro_id = 'P02';

UPDATE product
SET pro_price = pro_price * 1.1;

DELETE FROM product
WHERE pro_id = 'P03';

SELECT * FROM product;

SELECT pro_name, pro_size
FROM product;

select * from product
where pro_price >300000



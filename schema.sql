
create table customers(
	customer_id int primary key,
	customer_name varchar(100),
	country varchar(50)
);

create table products(
	product_id int primary key,
	description varchar(100),
	category varchar(50)
);

create table orders(
	order_id int primary key,
	customer_id int, 
	invoice_date date,
	total_amount decimal(10, 2),
	foreign key (customer_id) references customers(customer_id)
);

create table order_items(
	order_item_id int primary key,
	order_id int,
	product_id int, 
	quantity int, 
	unit_price decimal(10, 2),
	foreign key (order_id) references orders(order_id),
	foreign key (product_id) references products(product_id)
);

copy customers
from 'C:/scratch/da/sql-da/e-commerce-sales/data/customers.csv'
with (Format csv, header true, delimiter ',');

copy products 
from 'C:/scratch/da/sql-da/e-commerce-sales/data/products.csv'
with (Format csv, header true, delimiter ',');

copy orders
from 'C:/scratch/da/sql-da/e-commerce-sales/data/orders.csv'
with (Format csv, header true, delimiter ',');

copy order_items
from 'C:/scratch/da/sql-da/e-commerce-sales/data/order_items.csv'
with (Format csv, header true, delimiter ',');

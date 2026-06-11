select products.product_id, products.name, products.uom_id, products.price_per_unit, uom.uom_name
from products inner join uom on products.uom_id=uom.uom_id;
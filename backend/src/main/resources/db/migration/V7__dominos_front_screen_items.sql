-- Pin Cheese Volcano Peppy Paneer, Korean Paneer Tikka Garlic Bread, and Big Big 6in1 Pizza - Veg as Domino's top 3 front-screen preview items
UPDATE menu_items mi
JOIN canteens c ON mi.canteen_id = c.id
SET mi.order_count = CASE mi.name
    WHEN 'Cheese Volcano Peppy Paneer' THEN 500
    WHEN 'Korean Paneer Tikka Garlic Bread' THEN 490
    WHEN 'Big Big 6in1 Pizza - Veg' THEN 480
    ELSE mi.order_count
END
WHERE c.code = 'DOMINOS'
  AND mi.name IN (
      'Cheese Volcano Peppy Paneer',
      'Korean Paneer Tikka Garlic Bread',
      'Big Big 6in1 Pizza - Veg'
  );

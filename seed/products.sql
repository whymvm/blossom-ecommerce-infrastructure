-- Adds 12 example products, only if there are no products. Three of them have no stock.
-- The images are inside the frontend.
INSERT INTO products (id, version, name, description, price, category, stock, image_url, created_at, updated_at)
SELECT id::uuid, 0, name, description, price, category, stock, '/images/products/' || image, now(), now()
FROM (VALUES
  ('00000000-0000-4000-8000-000000000001', 'Wireless headphones', 'Headphones with soft ear pads and 30 hours of battery.', 129.90, 'ELECTRONICS', 15, 'wireless-headphones.webp'),
  ('00000000-0000-4000-8000-000000000002', 'Portable speaker', 'A small speaker that works in the rain.', 59.50, 'ELECTRONICS', 0, 'portable-speaker.webp'),
  ('00000000-0000-4000-8000-000000000003', 'Mechanical keyboard', 'A quiet keyboard with white lights.', 89.00, 'ELECTRONICS', 7, 'mechanical-keyboard.webp'),
  ('00000000-0000-4000-8000-000000000004', 'Cotton T-shirt', 'A soft T-shirt made of organic cotton.', 19.99, 'CLOTHING', 40, 'cotton-t-shirt.webp'),
  ('00000000-0000-4000-8000-000000000005', 'Rain jacket', 'A light jacket that keeps you dry.', 74.00, 'CLOTHING', 0, 'rain-jacket.webp'),
  ('00000000-0000-4000-8000-000000000006', 'Desk lamp', 'A small lamp with warm light for your desk.', 39.90, 'HOME', 8, 'desk-lamp.webp'),
  ('00000000-0000-4000-8000-000000000007', 'Floor lamp', 'A tall lamp for the living room.', 95.00, 'HOME', 3, 'floor-lamp.webp'),
  ('00000000-0000-4000-8000-000000000008', 'Coffee mug', 'A white mug for 350 ml of coffee.', 12.50, 'HOME', 60, 'coffee-mug.webp'),
  ('00000000-0000-4000-8000-000000000009', 'Bread at home', 'Forty easy bread recipes for new bakers.', 24.00, 'BOOKS', 12, 'bread-at-home.webp'),
  ('00000000-0000-4000-8000-000000000010', 'A short history of maps', 'How people learned to draw the world.', 18.75, 'BOOKS', 1, 'history-of-maps.webp'),
  ('00000000-0000-4000-8000-000000000011', 'Yoga mat', 'A mat that does not slip, 6 mm thick.', 29.90, 'SPORTS', 25, 'yoga-mat.webp'),
  ('00000000-0000-4000-8000-000000000012', 'Running shoes', 'Light shoes for long runs on the road.', 110.00, 'SPORTS', 0, 'running-shoes.webp')
) AS example (id, name, description, price, category, stock, image)
WHERE NOT EXISTS (SELECT FROM products);

SELECT count(*) AS products FROM products;

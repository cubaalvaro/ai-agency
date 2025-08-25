insert into clients (name, email, phone) values
('María López', 'maria@example.com', '+34600111222');

insert into matters (client_id, matter_type, summary, status)
select id, 'NDA', 'Prospective partnership NDA', 'new' from clients limit 1;

insert into properties (title, price, city, beds, baths, sqft, images)
values
('Ático con terraza', 350000, 'Madrid', 3, 2, 120, array['https://picsum.photos/seed/1/800/600']),
('Piso céntrico reformado', 275000, 'Valencia', 2, 1, 80, array['https://picsum.photos/seed/2/800/600']);

insert into accounts (name, meta_ad_account_id, currency)
values ('Demo Account', 'act_1234567890', 'EUR');
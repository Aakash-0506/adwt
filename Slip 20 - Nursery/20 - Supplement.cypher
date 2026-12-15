// Slip 20 supplement. Run each statement in a fresh database.
CREATE
(:Plant {name:'Rose', type:'Flowering', popular:true}),
(:Plant {name:'Jasmine', type:'Flowering', popular:true}),
(:Plant {name:'Money Plant', type:'Indoor', popular:true}),
(:Plant {name:'Creepers', type:'Creeper', popular:false}),
(:Plant {name:'Tulsi', type:'Medicinal', popular:true});

CREATE
(:Fertilizer {name:'Organic Fertilizer'}),
(:Fertilizer {name:'NPK Fertilizer'}),
(:Fertilizer {name:'Vermicompost'}),
(:Fertilizer {name:'Potash'}),
(:Fertilizer {name:'Urea'});

CREATE
(:Product {name:'Garden Pot'}),
(:Product {name:'Watering Can'}),
(:Product {name:'Gardening Tools'}),
(:Product {name:'Seeds'}),
(:Product {name:'Plant Support'});

CREATE
(:Supplier {name:'Green Nursery'}),
(:Supplier {name:'Agro World'}),
(:Supplier {name:'Plant House'}),
(:Supplier {name:'Nature Suppliers'}),
(:Supplier {name:'Garden Mart'});

CREATE
(:Customer {name:'Sachin'}),
(:Customer {name:'Sneha'}),
(:Customer {name:'Rahul'}),
(:Customer {name:'Priya'}),
(:Customer {name:'Sagar'}),
(:App {name:'Nursery App'});

MATCH
(r1:Supplier {name:'Green Nursery'}),
(r2:Supplier {name:'Agro World'}),
(r3:Supplier {name:'Plant House'}),
(r4:Supplier {name:'Nature Suppliers'}),
(r5:Supplier {name:'Garden Mart'}),
(c1:Customer {name:'Sachin'}),
(c2:Customer {name:'Sneha'}),
(c3:Customer {name:'Rahul'}),
(c4:Customer {name:'Priya'}),
(c5:Customer {name:'Sagar'}),
(app:App {name:'Nursery App'}),
(rose:Plant {name:'Rose'}),
(jasmine:Plant {name:'Jasmine'}),
(money:Plant {name:'Money Plant'}),
(creepers:Plant {name:'Creepers'}),
(tulsi:Plant {name:'Tulsi'}),
(organic:Fertilizer {name:'Organic Fertilizer'}),
(npk:Fertilizer {name:'NPK Fertilizer'}),
(vc:Fertilizer {name:'Vermicompost'}),
(potash:Fertilizer {name:'Potash'}),
(urea:Fertilizer {name:'Urea'}),
(pot:Product {name:'Garden Pot'}),
(can:Product {name:'Watering Can'}),
(tools:Product {name:'Gardening Tools'}),
(seeds:Product {name:'Seeds'}),
(support:Product {name:'Plant Support'})
CREATE
(r1)-[:SUPPLIES {quantity:800}]->(creepers),
(r2)-[:SUPPLIES {quantity:700}]->(creepers),
(r3)-[:SUPPLIES {quantity:600}]->(creepers),
(r4)-[:SUPPLIES {quantity:500}]->(creepers),
(r5)-[:SUPPLIES {quantity:400}]->(creepers),
(rose)-[:REQUIRES {quantity:10}]->(organic),
(jasmine)-[:REQUIRES {quantity:8}]->(npk),
(money)-[:REQUIRES {quantity:5}]->(vc),
(creepers)-[:REQUIRES {quantity:12}]->(potash),
(tulsi)-[:REQUIRES {quantity:6}]->(urea),
(c1)-[:PURCHASES {qty:600,purchaseDate:'2026-09-25'}]->(rose),
(c2)-[:PURCHASES {qty:700,purchaseDate:'2026-09-26'}]->(jasmine),
(c3)-[:PURCHASES {qty:550,purchaseDate:'2026-09-25'}]->(money),
(c4)-[:PURCHASES {qty:300,purchaseDate:'2026-09-20'}]->(creepers),
(c5)-[:PURCHASES {qty:450,purchaseDate:'2026-09-24'}]->(tulsi),
(c1)-[:PURCHASES {qty:2,purchaseDate:'2026-09-25'}]->(pot),
(c2)-[:PURCHASES {qty:1,purchaseDate:'2026-09-26'}]->(can),
(c1)-[:USES {useDate:'2026-09-25'}]->(app),
(c2)-[:USES {useDate:'2026-09-26'}]->(app),
(c3)-[:USES {useDate:'2026-09-25'}]->(app),
(c1)-[:RATES {rating:5}]->(app),
(c2)-[:RATES {rating:4}]->(app),
(c3)-[:RECOMMENDS {rating:5}]->(app);

MATCH (a)-[r]->(b) RETURN a, r, b;
// a
MATCH (p:Plant) RETURN DISTINCT p.type AS plantType;
// b
MATCH (p:Plant {type:'Flowering', popular:true}) RETURN p.name;
// c. Today and yesterday. The source uses fixed sample dates.
MATCH (:Customer)-[p:PURCHASES]->(plant:Plant)
WITH plant, p, date(p.purchaseDate) AS day
WHERE day >= date() - duration('P1D') AND day <= date()
WITH plant, sum(p.qty) AS units
WHERE units > 500
RETURN plant.name AS plantName, units
ORDER BY units DESC;
// d
MATCH (s:Supplier)-[r:SUPPLIES]->(:Plant {name:'Creepers'})
RETURN s.name AS supplier, r.quantity AS qty ORDER BY qty DESC;

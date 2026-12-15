// Run once in a fresh database for Slip 22
CREATE
  (n:Staff {name:'Mr. Narayan'}), (m:Staff {name:'Meera'}),
  (x:Section {name:'A'}), (y:Section {name:'B'}),
  (z:Section {name:'C'}),
  (a:Car {name:'Honda City', type:'Sedan'}),
  (b:Car {name:'Creta', type:'SUV'}),
  (c:Car {name:'Swift', type:'Hatchback'}),
  (p:Customer {name:'Priya'}), (q:Customer {name:'Om'}),
  (r:Customer {name:'Ravi'}), (t:Customer {name:'Tara'}),
  (n)-[:HANDLES]->(x), (n)-[:HANDLES]->(y), (m)-[:HANDLES]->(z),
  (x)-[:DISPLAYS]->(a), (y)-[:DISPLAYS]->(b), (z)-[:DISPLAYS]->(c),
  (p)-[:ENQUIRES]->(a), (q)-[:ENQUIRES]->(b), (q)-[:BUYS]->(b),
  (r)-[:ENQUIRES]->(b), (r)-[:BUYS]->(b),
  (t)-[:ENQUIRES]->(c), (t)-[:BUYS]->(c);

// View the graph
MATCH (a)-[r]->(b) RETURN a, r, b;

// a) List the car types and models on display.
MATCH (:Section)-[:DISPLAYS]->(m:Car)
RETURN DISTINCT m.type AS type, m.name AS model ORDER BY model;
// Expected: SUV / Creta, Sedan / Honda City, Hatchback / Swift

// b) Which sections does Mr. Narayan handle?
MATCH (:Staff {name:'Mr. Narayan'})-[:HANDLES]->(s:Section)
RETURN s.name AS section ORDER BY section;
// Expected: A and B

// c) Find customers who enquired but never purchased a car.
MATCH (c:Customer)-[:ENQUIRES]->(:Car)
WHERE NOT EXISTS { MATCH (c)-[:BUYS]->(:Car) }
RETURN DISTINCT c.name AS customer;
// Expected: Priya

// d) Find the highest-selling model.
MATCH (:Customer)-[b:BUYS]->(m:Car)
RETURN m.name AS model, count(b) AS sales
ORDER BY sales DESC, model LIMIT 1;
// Expected: Creta, with 2 sales

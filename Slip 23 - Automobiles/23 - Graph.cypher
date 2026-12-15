// Run once in a fresh database for Slip 23
CREATE
  (co:Company {name:'Metro Motors'}),
  (two:VehicleType {name:'Two Wheeler', wheels:2, seats:2}),
  (four:VehicleType {name:'Four Wheeler', wheels:4, seats:5}),
  (a:Customer {name:'Asha'}), (r:Customer {name:'Ravi'}),
  (n:Customer {name:'Neha'}),
  (co)-[:MAKES]->(two), (co)-[:MAKES]->(four),
  (a)-[:BUYS]->(two), (a)-[:BUYS]->(four),
  (r)-[:BUYS]->(two), (n)-[:BUYS]->(four),
  (a)-[:RATES {stars:5}]->(four), (r)-[:RATES {stars:4}]->(two),
  (a)-[:RECOMMENDS]->(four), (n)-[:RECOMMENDS]->(four),
  (r)-[:RECOMMENDS]->(two);

// View the graph
MATCH (a)-[r]->(b) RETURN a, r, b;

// a) List the characteristics of four-wheelers.
MATCH (v:VehicleType {wheels:4})
RETURN v.name AS type, v.wheels AS wheels, v.seats AS seats;
// Expected: Four Wheeler, 4 wheels, 5 seats

// b) Which customers bought a two-wheeler?
MATCH (c:Customer)-[:BUYS]->(:VehicleType {wheels:2})
RETURN DISTINCT c.name AS buyer ORDER BY buyer;
// Expected: Asha and Ravi

// c) Find customers who bought more than one vehicle type.
MATCH (c:Customer)-[:BUYS]->(v:VehicleType)
WITH c, count(DISTINCT v) AS types
WHERE types > 1
RETURN c.name AS buyer, types;
// Expected: Asha bought 2 types. Buying the same type twice counts only once.

// d) Find the most recommended vehicle type.
MATCH (c:Customer)-[:RECOMMENDS]->(v:VehicleType)
RETURN v.name AS type, count(DISTINCT c) AS votes
ORDER BY votes DESC, type LIMIT 1;
// Expected: Four Wheeler, with 2 recommendations

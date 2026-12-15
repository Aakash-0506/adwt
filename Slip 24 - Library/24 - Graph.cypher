// Run once in a fresh database for Slip 24
CREATE
  (t:BookType {name:'text'}), (r:BookType {name:'reference'}),
  (b:BookType {name:'bibliography'}),
  (x:Book {title:'Database Basics'}), (y:Book {title:'SQL Guide'}),
  (z:Book {title:'Research Index'}), (w:Book {title:'Web Basics'}),
  (x)-[:OF_TYPE]->(t), (y)-[:OF_TYPE]->(r),
  (z)-[:OF_TYPE]->(b), (w)-[:OF_TYPE]->(t),
  (a:Student {name:'Asha'}), (o:Student {name:'Om'}),
  (p:Student {name:'Priya'}),
  (a)-[:BUYS]->(x), (a)-[:BUYS]->(y), (o)-[:BUYS]->(w),
  (p)-[:BUYS]->(y), (p)-[:BUYS]->(z),
  (a)-[:RECOMMENDS]->(x), (o)-[:RECOMMENDS]->(w),
  (p)-[:RECOMMENDS]->(y), (a)-[:RATES {stars:5}]->(x);

// View the graph
MATCH (a)-[r]->(b) RETURN a, r, b;

// a) List all text books.
MATCH (b:Book)-[:OF_TYPE]->(:BookType {name:'text'})
RETURN b.title AS title ORDER BY title;
// Expected: Database Basics and Web Basics

// b) Who bought both text and reference books?
MATCH (s:Student)-[:BUYS]->(:Book)-[:OF_TYPE]->(t:BookType)
WITH s, collect(DISTINCT t.name) AS types
WHERE 'text' IN types AND 'reference' IN types
RETURN s.name AS student;
// Expected: Asha

// c) Find the most recommended book type.
MATCH (s:Student)-[:RECOMMENDS]->(:Book)-[:OF_TYPE]->(t:BookType)
RETURN t.name AS type, count(DISTINCT s) AS votes
ORDER BY votes DESC, type LIMIT 1;
// Expected: text, with 2 recommendations

// d) Who bought books of more than one type?
MATCH (s:Student)-[:BUYS]->(:Book)-[:OF_TYPE]->(t:BookType)
WITH s, count(DISTINCT t) AS types WHERE types > 1
RETURN s.name AS student, types ORDER BY student;
// Expected: Asha and Priya each bought 2 types.

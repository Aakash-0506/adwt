// Run once in a fresh database for Slip 25
CREATE
  (u:University {name:'City University'}),
  (p:Department {name:'Physics', building:'A'}),
  (g:Department {name:'Geography', building:'B'}),
  (m:Department {name:'Mathematics', building:'C'}),
  (c:Department {name:'Computer', building:'D'}),
  (o:Course {name:'Optics'}), (d:Course {name:'Data Analysis'}),
  (s:Course {name:'GIS'}), (w:Course {name:'Weather Studies'}),
  (a:Person {name:'Asha'}), (r:Person {name:'Ravi'}),
  (u)-[:HAS]->(p), (u)-[:HAS]->(g),
  (u)-[:HAS]->(m), (u)-[:HAS]->(c),
  (p)-[:OFFERS]->(o), (p)-[:OFFERS]->(d),
  (g)-[:OFFERS]->(s), (g)-[:OFFERS]->(w),
  (m)-[:OFFERS]->(d), (c)-[:OFFERS]->(d),
  (a)-[:RECOMMENDS]->(s), (r)-[:RECOMMENDS]->(s),
  (a)-[:RECOMMENDS]->(w);

// View the graph
MATCH (a)-[r]->(b) RETURN a, r, b;

// a) List all departments in the university.
MATCH (:University {name:'City University'})-[:HAS]->(d:Department)
RETURN d.name AS department, d.building AS building
ORDER BY building;
// Expected: Physics (A), Geography (B), Mathematics (C), Computer (D)

// b) List the courses offered by Physics.
MATCH (:Department {name:'Physics'})-[:OFFERS]->(c:Course)
RETURN c.name AS course ORDER BY course;
// Expected: Data Analysis and Optics

// c) Find the most recommended Geography course.
MATCH (:Department {name:'Geography'})-[:OFFERS]->(c:Course)
MATCH (p:Person)-[:RECOMMENDS]->(c)
RETURN c.name AS course, count(DISTINCT p) AS votes
ORDER BY votes DESC, course LIMIT 1;
// Expected: GIS, with 2 recommendations

// d) Which courses do Mathematics and Computer share?
MATCH (:Department {name:'Mathematics'})-[:OFFERS]->(c:Course)
MATCH (:Department {name:'Computer'})-[:OFFERS]->(c)
RETURN DISTINCT c.name AS course ORDER BY course;
// Expected: Data Analysis

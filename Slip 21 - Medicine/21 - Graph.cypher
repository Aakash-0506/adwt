// Run once in a fresh database for Slip 21
CREATE
  (b:Brand {name:'Cipla'}),
  (d:Brand {name:'Dr. Reddy'}),
  (s:Brand {name:'SunPharma'}),
  (a:Medicine {name:'Med A', form:'Tablet'}),
  (c:Medicine {name:'Med B', form:'Syrup'}),
  (p:Medicine {name:'Med C', form:'Powder'}),
  (r:State {name:'Rajasthan'}),
  (g:State {name:'Gujarat'}),
  (b)-[:MAKES]->(a), (d)-[:MAKES]->(c), (s)-[:MAKES]->(p),
  (a)-[:USED_IN {pct:90}]->(r), (a)-[:USED_IN {pct:95}]->(g),
  (c)-[:USED_IN {pct:93}]->(r), (c)-[:USED_IN {pct:48}]->(g),
  (p)-[:USED_IN {pct:62}]->(r), (p)-[:USED_IN {pct:92}]->(g);

// View the graph
MATCH (a)-[r]->(b) RETURN a, r, b;

// a) List all medicine names.
MATCH (m:Medicine)
RETURN DISTINCT m.name AS medicine ORDER BY medicine;
// Expected: Med A, Med B, Med C

// b) Find medicines with high usage in Rajasthan.
MATCH (m:Medicine)-[u:USED_IN]->(:State {name:'Rajasthan'})
WHERE u.pct >= 90
RETURN m.name AS medicine, u.pct AS pct ORDER BY medicine;
// Expected: Med A (90%), Med B (93%)

// c) List highly used tablets in Gujarat.
MATCH (m:Medicine {form:'Tablet'})-[u:USED_IN]->(s:State)
WHERE s.name = 'Gujarat' AND u.pct >= 90
RETURN m.name AS tablet, u.pct AS pct;
// Expected: Med A (95%). Med C is a powder, so it is excluded.

// d) Find powder products and the brands that make them.
MATCH (b:Brand)-[:MAKES]->(m:Medicine {form:'Powder'})
RETURN b.name AS manufacturer, m.name AS medicine;
// Expected: SunPharma makes Med C.

CREATE
// Users
(u1:User {name: "Ana"}),
(u2:User {name: "Bruno"}),
(u3:User {name: "Carlos"}),
(u4:User {name: "Diana"}),
(u5:User {name: "Eduardo"}),

// Artists
(ar1:Artist {name: "Imagine Dragons"}),
(ar2:Artist {name: "Adele"}),
(ar3:Artist {name: "The Weeknd"}),
(ar4:Artist {name: "Taylor Swift"}),

// Genres
(g1:Genre {name: "Pop"}),
(g2:Genre {name: "Rock"}),
(g3:Genre {name: "R&B"}),

// Musics
(m1:Music {title: "Believer"}),
(m2:Music {title: "Hello"}),
(m3:Music {title: "Blinding Lights"}),
(m4:Music {title: "Shake It Off"}),
(m5:Music {title: "Radioactive"}),
(m6:Music {title: "Someone Like You"});


MATCH (ar:Artist {name:"Imagine Dragons"}), (m:Music {title:"Believer"})
CREATE (ar)-[:CREATED]->(m);

MATCH (ar:Artist {name:"Imagine Dragons"}), (m:Music {title:"Radioactive"})
CREATE (ar)-[:CREATED]->(m);

MATCH (ar:Artist {name:"Adele"}), (m:Music {title:"Hello"})
CREATE (ar)-[:CREATED]->(m);

MATCH (ar:Artist {name:"Adele"}), (m:Music {title:"Someone Like You"})
CREATE (ar)-[:CREATED]->(m);

MATCH (ar:Artist {name:"The Weeknd"}), (m:Music {title:"Blinding Lights"})
CREATE (ar)-[:CREATED]->(m);

MATCH (ar:Artist {name:"Taylor Swift"}), (m:Music {title:"Shake It Off"})
CREATE (ar)-[:CREATED]->(m);



MATCH (m:Music {title:"Believer"}), (g:Genre {name:"Rock"})
CREATE (m)-[:IN_GENRE]->(g);

MATCH (m:Music {title:"Radioactive"}), (g:Genre {name:"Rock"})
CREATE (m)-[:IN_GENRE]->(g);

MATCH (m:Music {title:"Hello"}), (g:Genre {name:"Pop"})
CREATE (m)-[:IN_GENRE]->(g);

MATCH (m:Music {title:"Someone Like You"}), (g:Genre {name:"Pop"})
CREATE (m)-[:IN_GENRE]->(g);

MATCH (m:Music {title:"Blinding Lights"}), (g:Genre {name:"R&B"})
CREATE (m)-[:IN_GENRE]->(g);

MATCH (m:Music {title:"Shake It Off"}), (g:Genre {name:"Pop"})
CREATE (m)-[:IN_GENRE]->(g);



MATCH (u:User {name:"Ana"}), (m:Music {title:"Believer"})
CREATE (u)-[:LISTENED {times: 20}]->(m),
       (u)-[:LIKED {rating: 5}]->(m);

MATCH (u:User {name:"Bruno"}), (m:Music {title:"Believer"})
CREATE (u)-[:LISTENED {times: 15}]->(m);

MATCH (u:User {name:"Bruno"}), (m:Music {title:"Radioactive"})
CREATE (u)-[:LIKED {rating: 4}]->(m);

MATCH (u:User {name:"Carlos"}), (m:Music {title:"Hello"})
CREATE (u)-[:LIKED {rating: 5}]->(m);

MATCH (u:User {name:"Diana"}), (m:Music {title:"Blinding Lights"})
CREATE (u)-[:LIKED {rating: 5}]->(m);

MATCH (u:User {name:"Eduardo"}), (m:Music {title:"Shake It Off"})
CREATE (u)-[:LIKED {rating: 4}]->(m);

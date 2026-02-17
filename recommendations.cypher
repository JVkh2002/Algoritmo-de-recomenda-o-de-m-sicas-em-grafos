// =====================================================
// RECOMENDAÇÃO 1 — Usuários com gostos parecidos
// =====================================================
// Recomenda músicas curtidas por usuários similares

MATCH (u:User {name: "Ana"})-[:LIKED]->(m:Music)<-[:LIKED]-(other:User)
MATCH (other)-[:LIKED]->(rec:Music)
WHERE NOT (u)-[:LIKED]->(rec)
RETURN DISTINCT rec.title AS recommended_music;



// =====================================================
// RECOMENDAÇÃO 2 — Baseado em gênero favorito
// =====================================================
// Sugere músicas do mesmo gênero que o usuário gosta

MATCH (u:User {name: "Ana"})-[:LIKED]->(:Music)-[:IN_GENRE]->(g:Genre)
MATCH (rec:Music)-[:IN_GENRE]->(g)
WHERE NOT (u)-[:LIKED]->(rec)
RETURN DISTINCT rec.title AS recommended_music;



// =====================================================
// RECOMENDAÇÃO 3 — Baseado em artistas seguidos
// =====================================================
// Sugere músicas de artistas que o usuário segue

MATCH (u:User {name: "Ana"})-[:FOLLOWS]->(a:Artist)-[:CREATED]->(m:Music)
WHERE NOT (u)-[:LIKED]->(m)
RETURN m.title AS recommended_music;



// =====================================================
// RECOMENDAÇÃO 4 — Músicas populares entre usuários
// =====================================================
// Sugere músicas com mais curtidas na plataforma

MATCH (m:Music)<-[l:LIKED]-()
RETURN m.title AS music, COUNT(l) AS likes
ORDER BY likes DESC
LIMIT 5;



// =====================================================
// RECOMENDAÇÃO 5 — Baseado em número de reproduções
// =====================================================
// Sugere músicas mais ouvidas por outros usuários

MATCH (other:User)-[r:LISTENED]->(m:Music)
WHERE r.times > 10
RETURN m.title AS music, r.times
ORDER BY r.times DESC
LIMIT 5;

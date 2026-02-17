# 🎵 Sistema de Recomendação de Músicas com Neo4j

Este projeto implementa um sistema de recomendação de músicas utilizando banco de dados em grafo (Neo4j).

## 📌 Objetivo

Identificar padrões de escuta dos usuários e sugerir novas músicas com base em:

- Similaridade entre usuários
- Preferências de gênero
- Artistas seguidos

## 🧠 Modelagem do Grafo

Entidades:

- User
- Music
- Artist
- Genre

Relacionamentos:

- LISTENED (times)
- LIKED (rating)
- FOLLOWS
- CREATED
- IN_GENRE

## 🚀 Como executar

1. Instalar Neo4j Desktop ou usar Docker
2. Executar o script: cypher/create_graph.cypher
3. Executar consultas de recomendação: cypher/recommendations.cypher


## 📊 Exemplos de Recomendações

Consulta baseada em usuários similares:

```cypher
MATCH (u:User {name:"Ana"})-[:LIKED]->(m:Music)<-[:LIKED]-(other:User)
MATCH (other)-[:LIKED]->(rec:Music)
WHERE NOT (u)-[:LIKED]->(rec)
RETURN DISTINCT rec.title;



docker exec -t shard1 mongosh --port 27018 --eval 'print("Count on shard1: " + db.helloDoc.countDocuments())' somedb
docker exec -t shard2 mongosh --port 27019 --eval 'print("Count on shard2: " + db.helloDoc.countDocuments())' somedb
docker exec -t mongos_router mongosh --port 27020 --eval 'print("Total count: " + db.helloDoc.countDocuments())' somedb


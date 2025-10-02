docker exec -t Shard1r1 mongosh --port 27017 --eval 'print("Count on shard1: " + db.helloDoc.countDocuments())' somedb
docker exec -t Shard2r1 mongosh --port 27017 --eval 'print("Count on shard2: " + db.helloDoc.countDocuments())' somedb
docker exec -t mongos_router mongosh --port 27017 --eval 'print("Total count: " + db.helloDoc.countDocuments())' somedb


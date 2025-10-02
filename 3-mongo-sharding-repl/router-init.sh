docker exec -t mongos_router mongosh --port 27017 --eval '
  sh.addShard("shard1_rs/Shard1r1:27017,Shard1r2:27017,Shard1r3:27017")
  sh.addShard("shard2_rs/Shard2r1:27017,Shard2r2:27017,Shard2r3:27017")
  sh.enableSharding("somedb");
  sh.shardCollection("somedb.helloDoc", { "name" : "hashed" } );
'

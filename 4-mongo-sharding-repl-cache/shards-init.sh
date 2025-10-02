docker exec -t Shard1r1 mongosh --port 27017 --eval '
rs.initiate(
  {
    _id: "shard1_rs",
    members: [
      { _id : 0, host : "Shard1r1:27017" },
      { _id : 1, host : "Shard1r2:27017" },
      { _id : 2, host : "Shard1r3:27017" }
    ]
  }
)
'
docker exec -t Shard2r1 mongosh --port 27017 --eval '
rs.initiate(
  {
    _id: "shard2_rs",
    members: [
      { _id : 0, host : "Shard2r1:27017" },
      { _id : 1, host : "Shard2r2:27017" },
      { _id : 2, host : "Shard2r3:27017" }
    ]
  }
)
'

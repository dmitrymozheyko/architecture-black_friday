docker exec -t ConfigServer1 mongosh --port 27017 --eval '
rs.initiate(
  {
    _id: "config_rs",
    configsvr: true,
    members: [
      { _id : 0, host : "ConfigServer1:27017" },
      { _id : 1, host : "ConfigServer2:27017" },
      { _id : 2, host : "ConfigServer3:27017" }
    ]
  }
)
'

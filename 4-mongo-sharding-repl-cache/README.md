# Запуск mongodb в режиме шардинга с репликацией и кешированием
## Как запустить:

### Поднимаем сервисы:
```shell
docker compose -f mongo-sharding-repl-cache.yaml up -d
```

### Инициализируем сервисы конфигурации:
```shell
./config-srv-init.sh
```

### Инициализируем шарды:
```shell
./shards-init.sh
```

### Инициализируем роутер:
```shell
./router-init.sh
```

### Наполняем данными:
```shell
./init-data.sh
```

### Просмотр данных:
```shell
./show-data.sh
```

## Удаление:
```shell
docker compose -f mongo-sharding-repl-cache.yaml down
docker volume rm mongo-sharding-repl_ConfigServer1 mongo-sharding-repl_ConfigServer2 mongo-sharding-repl_ConfigServer3 mongo-sharding-repl_Shard1r1 mongo-sharding-repl_Shard1r2 mongo-sharding-repl_Shard1r3 mongo-sharding-repl_Shard2r1 mongo-sharding-repl_Shard2r2 mongo-sharding-repl_Shard2r3 mongo-sharding-repl_Redis
```

# Запуск mongodb в режиме шардинга
## Как запустить:

### Поднимаем сервисы:
```shell
docker compose -f mongo-sharding.yaml up -d
```

### Инициализируем сервис конфигурации:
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
docker compose -f mongo-sharding.yaml down
docker volume rm mongo-sharding_config-data mongo-sharding_shard1-data mongo-sharding_shard2-data 
```

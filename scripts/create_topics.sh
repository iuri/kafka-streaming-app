# enter in the container 
docker exec -it kafka bash

# create topic with CLI. (outside container)
docker exec -it kafka kafka-topics --create --topic orders_stream --bootstrap-server localhost:9092 --partitions 3 --replication-factor 1

# produce data to topic (outside container)
docker exec -it kafka kafka-console-producer --topic orders_stream --bootstrap-server localhost:9092

# check of Kafka has data (outside container)  
docker exec -it kafka kafka-console-consumer --bootstrap-server kafka:9092 --topic orders_stream --from-beginning

# Check error logs (inside container kafka-connect -- good for silent errors)
docker logs kafka-connect --tail 100 -f 
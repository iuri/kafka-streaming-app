#!/bin/bash

curl -X POST http://localhost:8083/connectors \
  -H "Content-Type: application/json" \
  -d '{
    "name": "postgresql-orders-sink-raw",
    "config": {
      "connector.class": "io.confluent.connect.jdbc.JdbcSinkConnector",
      "tasks.max": "1",
      "topics": "orders_stream",
      "connection.url": "jdbc:postgresql://172.17.0.1:5432/streaming_lab",
      "connection.user": "postgres",
      "connection.password": "admin",
      
      "insert.mode": "insert",
      "pk.mode": "none",
      "table.name.format": "bronze.orders_raw",
      "delete.enabled": "false",
      
      "key.converter": "org.apache.kafka.connect.storage.StringConverter",
      "value.converter": "org.apache.kafka.connect.storage.StringConverter",

      "transforms": "hoistValue",
      "transforms.hoistValue.type": "org.apache.kafka.connect.transforms.HoistField$Value",
      "transforms.hoistValue.field": "data",

      "errors.tolerance": "all",
      "errors.log.enable": "true"
    }
  }'
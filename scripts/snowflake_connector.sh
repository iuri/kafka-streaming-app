#!/bin/bash

curl -X POST http://localhost:8083/connectors \
-H "Content-Type: application/json" \
-d '{
  "name": "snowflake-orders-sink",
  "config": {
    "connector.class": "com.snowflake.kafka.connector.SnowflakeStreamingSinkConnector",
    "topics": "orders-stream",
    "snowflake.url.name": "ujc72542.us-east-1.snowflakecomputing.com",
    "snowflake.user.name": "KAFKA_CONNECTOR",
    "snowflake.role.name": "KAFKA_CONNECT_ROLE",
    "snowflake.private.key": "-----BEGIN PRIVATE KEY-----\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQD0SUDGIbtTq/3Hd41/ldaQc8jxaFv58hnZaDglx0bshpe9tOsC8WD4objnJUbrBDNyL2harIJ931/cOp08DBejTYLqr+bA13OqjOL8J7DhN5alCVkMPnhhIUDZf9FzxXxmj8QXKDI6zggz4G9QpL1G2SYvBvlIHU4LaD/KqF7zS69h891tZeMkPFgYomXvbeDmETz80XttqHvlscxGNLP2oHKSYXOO10u5qRZVbjIHuFZ1jRGDIJY91xIwtieBBSouxa+LE/e5Z+9YGgBw4uNrFX2BYbVDbrV6odYsh5fdMRUL7Pwx0doK1TYv98C4A2xNDd5meMFLpkOYvkF+1pRPAgMBAAECggEAPt/r0BM2h96ovwJCZShHxX5HpfraUYbCqHZunSqhUpeBzs4V/vfpoZTeZn/ttOer5iPVlCD6pTMtFR3xAleKbfmxTH5hwhiyKJ+CfKwqlo0cNPYm+UPK8BUC//gqDMYzsqImMl+iLgiBi/ikLfl4zhduAISm/KyuPbljUeHsLmo3ypTVN8WzfDcNAtZSdadrBKtOLsWHmYuOM3Ok22JV3DqF+fEGwfWe07ikj/PdvpHYccwLIhJAiAI/rFI//XcHATMtyls2+Eim+3ybbhPPTfzMbSZn/8svlOvdn8MBjEC0t/eyKBM/ALkxWPubt18o8tSfE74vqKUg05oHkm0PoQKBgQD6z1VmJ2tV8wG1tNNOSP8fD4a/fea6vfng7PPjZtZOOZolybq2R6hq3kjYoiSuF/VyZt5GdUFfTaKZbeJufuNqnkp6nrs8xAaMA4Pdkkjue+gBexEyyGDWaTPMZ7+TeonmDjCqRo4zTJDD9ROZWPL7zkK5MS+ZXKDOJN1NCJIgNQKBgQD5V1wd19+MX8Cn8jyl8mitIsDXETl0BxzKs8BFxLsT3ev7AT68/Ws1di+cVT78xD2nmVRTfZyj/m3InKyP6gvTeQPu90IwIUbuWLiDOyFAPnWBs5bKYnr4gKcf3x5SdyNA1CUwWgha3EDkz6szSQt05YvMobBOQd+81SXuJD468wKBgQD2NL2ycBPP5aLSCtY7TTET/pvaMu9idcdr429u1a6eT7FgUu00rpdHgTmlX1X+iIpraUvdgpFPythJITNcILeCHC0kvdkzx4Jdw72YrldltMCFY5f4b/ePwuoUR+wqC+p+qYNgQ66n8QtTMauxpz2vrkSVoxEEzYcVld6gFj/L2QKBgQDKjWw4liB1EWgZRtB74qOkWoIbdFOe7RQ3mrRMORfceMB15LoJnziTcpIUxq9neSe42fdF59ny4wJeIOCR/Ihk338Rhm2PWckcYJhriwJlBRhCKBkMCdppu2GIo6EnTr8lr/ESCWGWJizVc9pYzDLxYHQj5QmrWRofdWvdvDWNfwKBgQCmPyPxn7nxxEFKkBJ4mv0sCjcAEW4g3BI2XSpVAs5nYL9RgkAYlRs+IWW5fg8EGMj12Xi50ilrZNvdKjGQ1R21nW13EROL5WXA8U95CqMswRrP0HgjqIAIPbt2TM26lZ9LReSFnfXDlEz5z3orzr8Fplp5jHbvGIKg5Rzx12haxg==\n-----END PRIVATE KEY-----",
    "snowflake.warehouse": "COMPUTE_WH",
    "snowflake.database.name": "STREAMING_LAB",
    "snowflake.schema.name": "RAW",
    "snowflake.table.name": "ORDERS_STREAM",
    "value.converter": "org.apache.kafka.connect.json.JsonConverter",
    "value.converter.schemas.enable": "false",
    "snowflake.streaming.validate.compatibility.with.classic": "false"
  }
}'
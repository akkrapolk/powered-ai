# Order API - Order Query API Rate Limiting Strategy Optimization

To ensure the stable operation and service quality of the Order Inquiry API, the Open Platform will implement rate limiting controls on its call frequency. Starting from October 31, 2025, a "maximum of 10 calls allowed within any 30-second period" will be enforced for requests from the same seller to inquire about the same order. This measure aims to prevent system load caused by high-frequency calls and ensure fairness and availability of the service. We kindly request partners to understand and adjust their calling strategies accordingly.

## Update time
October 31, 2025

## Involving APIs
API Name

API Path

Rate Limiting Strategy

GetOrder

/order/get

The same authorized seller account can only query the same order up to 10 times within any 30-second period.

Note: The count is independently tracked for each API and does not interfere with one another.

GetOrderItems

/order/items/get

GetMultipleOrderItems

/orders/items/get

## Error Response Demo
```json
{

  "code": "6",

  "type": "ISP",

  "message": "E1009: Query limit exceeded for seller 300163725140 and order 488779627143475 request id : 2166cfa517617241480398875e1d17",

  "request_id": "212a71d317617241482032280",

  "_trace_id_": "2166cfa517617241480398875e1d17"

}
```
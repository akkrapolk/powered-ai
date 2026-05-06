# Lazada Service Provider Center

## App Name
eTaxGo

## App Key
136535

## App Secret
zrJGn4KKzkLOwlIUqDzvbJXGTKUa3KaH

## Sensitive Data Privilege
Mask

## API Call Limit
10000/1 day

## App Category
Seller In-house APP

## App Status
Testing

## Callback URL
https://app.uat.etaxgo.com/settings/integration?integrationSettingId=400049

## Push Mechanism > Callback URL
https://api.uat.etaxgo.com/integration/webhook/lazada

### enabled
- Order Information
- Product Information
- System Notification
- Promotion Information
- Seller Information
- Fulfillment Information

## Authorization Information
Authorized Policy: Allow binding users to authorize
Access Token Duration: 7 days
Refresh Token Duration: 30 days
Authorized Page: Show Auth Page
Authorized Agreement: OAuth2.0 Server-side
Authorized User Limit: 5

## API Permission Group
Security | DataMoat Login, DataMoat ComputeRisk
System Tools | generate access_token, refresh access_token
Product Management | CreateProduct, UpdateProduct, RemoveProduct, UploadImage, MigrateImage, MigrateImages, SetImages
Seller Profile | SellerUpdate, UserUpdate
Product Information | GetProducts, GetQcStatus, GetResponse，GetProductItem
Price Stock Management | UpdatePriceQuantity
Logistics | GetShipmentProviders
Order Fulfillment | SetStatusToPackedByMarketplace, SetStatusToReadyToShip, SetInvoiceNumber, SetStatusToCanceled
Order Information | GetOrder, GetOrders, GetOrderItems, GetMultipleOrderItems, GetFailureReasons, GetDocument
...
Seller Information | Includes GetSeller API. Permission group to share seller information with ISVs

## Authorized Seller Whitelist
The maximum number of seller is 5
Seller ID: TH1JI00U47
Country: Thailand

## Home > Testing Tools > Loan Test Account
Seller ID: TH1JI00U47
Test Seller Account: LzdOp_TH_test@163.com
Test Buyer Account: lzd.th.bf8cd56338@alitest.com
Expire Date: 2026-05-10 11:29:02

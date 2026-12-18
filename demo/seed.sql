-- Small synthetic dataset. No external CSVs or database dump required.
BEGIN;
INSERT INTO manager (managerid,name) VALUES (1,'Demo Manager A'),(2,'Demo Manager B');
INSERT INTO branch (branchid,managerid,name) VALUES (1,1,'Demo North'),(2,2,'Demo South');
INSERT INTO customer (customerid,walletid,balance,name,email,creditlimit,incomelevel,nature,membershiptier,totalpoints)
VALUES (1,101,200,'Demo Customer A','customer-a@example.com',100,'80000','individual','Gold',10),
       (2,102,100,'Demo Customer B','customer-b@example.com',100,'80000','individual','Silver',5);
INSERT INTO supplier (supplierid,name) VALUES (1,'Demo Supplier');
INSERT INTO product (productid,name,category,subcategory,costprice,specifications,discount)
VALUES (1,'Demo Widget','Demo','Hardware',10,'{"color":"blue"}',0),
       (2,'Demo Cable','Demo','Accessories',5,'{"length":2}',0),
       (3,'Demo Case','Demo','Accessories',3,'{"color":"black"}',0);
INSERT INTO shipment (shipmentid,shippingcost,packagetype,packagesize,shipmethod)
VALUES (1,2,'Box','Small','Air (Post)'),(2,2,'Envelope','Small','Ground');
INSERT INTO "Order" (orderid,customerid,shipmentid,branchid,status,priority,date)
VALUES (1,1,1,1,'Received','Low',now()),(2,2,2,2,'Stocking','Low',now());
INSERT INTO orderitem (orderid,productid,itemstatus,quantity,purchaseprice,paymentmethod)
VALUES (1,1,'Received',2,15,'Cash'),(1,2,'Received',1,8,'Cash'),(2,3,'Stocking',3,6,'Cash');
INSERT INTO stocks (branchid,productid,saleprice,quantity) VALUES (1,1,15,20),(1,2,8,20),(2,3,6,20);
INSERT INTO supplies (branchid,supplierid,productid,supplyprice,supplytime)
VALUES (1,1,1,10,now()),(1,1,2,5,now()),(2,1,3,3,now());
INSERT INTO wallettransaction (transactionid,walletid,amount,date,type) VALUES (1,101,50,now(),'Credit');
INSERT INTO repayment (repaymentid,orderid,amount,date,method) VALUES (1,1,38,now(),'Cash');
INSERT INTO feedback (feedbackid,orderid,productid,rating,comment,ispublic)
VALUES (1,1,1,5,'Synthetic demonstration feedback',true);
INSERT INTO returnrequest (returnid,orderid,productid,result,reason,requestdate)
VALUES (1,1,1,'pending_review','Synthetic demonstration request',now());
COMMIT;

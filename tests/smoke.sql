\set ON_ERROR_STOP on
SET plpgsql.check_asserts = on;
BEGIN;
DO $$ BEGIN
  ASSERT (SELECT count(*) FROM product)=3 AND (SELECT count(*) FROM "Order")=2;
  RAISE NOTICE 'PASS 01: synthetic seed loaded';
  BEGIN
    UPDATE product SET discount=2 WHERE productid=1;
    RAISE EXCEPTION 'Discount was accepted' USING ERRCODE='assert_failure';
  EXCEPTION WHEN check_violation THEN NULL; END;
  RAISE NOTICE 'PASS 02: discount range rejected';
  BEGIN
    UPDATE customer SET email='invalid-email' WHERE customerid=1;
    RAISE EXCEPTION 'Email was accepted' USING ERRCODE='assert_failure';
  EXCEPTION WHEN check_violation THEN NULL; END;
  RAISE NOTICE 'PASS 03: invalid email rejected';
  BEGIN
    INSERT INTO orderitem(orderid,productid,itemstatus,quantity) VALUES (2,999,'Stocking',1);
    RAISE EXCEPTION 'Missing product was accepted' USING ERRCODE='assert_failure';
  EXCEPTION WHEN foreign_key_violation THEN NULL; END;
  RAISE NOTICE 'PASS 04: foreign key enforced';
  BEGIN
    UPDATE "Order" SET status='Stocking' WHERE orderid=1;
    RAISE EXCEPTION 'Backward transition was accepted' USING ERRCODE='assert_failure';
  EXCEPTION WHEN raise_exception THEN NULL; END;
  RAISE NOTICE 'PASS 05: order cannot move backwards';
  BEGIN
    UPDATE shipment SET packagetype='Envelope',packagesize='Large',shipmethod='Air (Post)' WHERE shipmentid=1;
    RAISE EXCEPTION 'Invalid packaging was accepted' USING ERRCODE='assert_failure';
  EXCEPTION WHEN check_violation THEN NULL; END;
  RAISE NOTICE 'PASS 06: shipment packaging rule enforced';
  BEGIN
    UPDATE customer SET balance=-101 WHERE customerid=1;
    RAISE EXCEPTION 'Excess debt was accepted' USING ERRCODE='assert_failure';
  EXCEPTION WHEN check_violation THEN NULL; END;
  RAISE NOTICE 'PASS 07: wallet credit limit enforced';
  BEGIN
    UPDATE branch SET managerid=1 WHERE branchid=2;
    RAISE EXCEPTION 'Duplicate manager was accepted' USING ERRCODE='assert_failure';
  EXCEPTION WHEN unique_violation THEN NULL; END;
  RAISE NOTICE 'PASS 08: unique branch manager enforced';
  UPDATE returnrequest SET result='approved' WHERE returnid=1;
  ASSERT (SELECT decisiondate IS NOT NULL FROM returnrequest WHERE returnid=1);
  BEGIN
    UPDATE returnrequest SET result='rejected' WHERE returnid=1;
    RAISE EXCEPTION 'Final return status changed' USING ERRCODE='assert_failure';
  EXCEPTION WHEN raise_exception THEN NULL; END;
  RAISE NOTICE 'PASS 09: final return state and decision time enforced';
  ASSERT (SELECT sum(revenue) FROM q1_avg_profit_margin_by_subcategory('Demo'))=38;
  RAISE NOTICE 'PASS 10: analytical query returns expected revenue';
  ASSERT (SELECT sum(total_sales) FROM mv_daily_sales_profit)=56;
  ASSERT (SELECT count(*) FROM vw_branch_customers)=2;
  ASSERT (SELECT sum(total_spent) FROM vw_customer_loyalty_marketing)=56;
  ASSERT (SELECT unshipped_order_count FROM vw_unshipped_product_order_counts WHERE productid=3)=1;
  ASSERT (SELECT count(*) FROM vw_pending_return_requests)=0;
  RAISE NOTICE 'PASS 11: all five views return expected results';
  DELETE FROM branch WHERE branchid=1;
  ASSERT (SELECT count(*) FROM "Order")=2;
  ASSERT (SELECT branchid FROM "Order" WHERE orderid=1)=-1;
  RAISE NOTICE 'PASS 12: branch deletion preserves orders';
END $$;
ROLLBACK;

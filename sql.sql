Join Query : 
 
   SELECT E.EMPNO, E.ENAME, E.HIREDATE, E.SAL, E.DEPTNO, D.DNAME, D.LOC
    INTO v_empno, v_ename, v_hiredate, v_sal, v_deptno, v_dname, v_loc
    FROM EMP E
    JOIN DEPT D ON E.DEPTNO = D.DEPTNO
    WHERE E.EMPNO = v_empno;


for save in database and rollback changes from database

    IF (v_total_after - v_total_before) > 5500 THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Increment rolled back. Increase exceeded 5500.');
    ELSE
        COMMIT;

Exception

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('No employee found with Empno = ' || v_empno);
END;

Cursor :

CURSOR emp_cur IS
        SELECT EMPNO, ENAME, SAL, DEPTNO, JOB
        FROM EMP
        WHERE JOB IN ('CLERK', 'MANAGER');

joint

CURSOR emp_cur IS
        SELECT E.EMPNO, E.ENAME, E.SAL, E.DEPTNO, D.DNAME, D.LOC
        FROM EMP E
        JOIN DEPT D ON E.DEPTNO = D.DEPTNO;

CREATE TABLE WORKER (
    worker_id      NUMBER,
    name           VARCHAR2(50) NOT NULL,
    wage_per_hour  NUMBER CHECK (wage_per_hour >= 0),
    specialized_in VARCHAR2(50),
    manager_id     NUMBER,
    CONSTRAINT pk_worker PRIMARY KEY (worker_id, manager_id)
);


CREATE TABLE JOB_ASSIGNED (
    worker_id      NUMBER,
    manager_id     NUMBER,
    job_id         NUMBER,
    starting_date  DATE,
    number_of_days NUMBER,
    CONSTRAINT fk_worker FOREIGN KEY (worker_id, manager_id) REFERENCES WORKER(worker_id, manager_id),
    CONSTRAINT fk_job FOREIGN KEY (job_id) REFERENCES JOB(job_id)
);

CREATE OR REPLACE FUNCTION cube_number (
    p_num IN NUMBER
) RETURN NUMBER
IS
    v_cube NUMBER;
BEGIN
    v_cube := p_num * p_num * p_num;
    RETURN v_cube;
END;
/

CREATE OR REPLACE PROCEDURE project_count (
    p_worker_id   IN  NUMBER,
    p_num_projects OUT NUMBER
) IS
BEGIN
    SELECT COUNT(*)
    INTO p_num_projects
    FROM JOB_ASSIGNED
    WHERE worker_id = p_worker_id;

END;
/


    IF v_sal <= 1850 THEN
        RAISE ex_low_salary;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('No employee found with EMPNO = ' || v_empno);
    WHEN ex_low_salary THEN
        DBMS_OUTPUT.PUT_LINE('Salary of employee ' || v_empno || ' is less than or equal to 1850. Block terminated.');
END;


db.TEAM.insertMany([
  { no: 1, name: "ST", salary: 2000, role: "OB" },
  { no: 2, name: "MSD", salary: 1500, role: "WK" }])

db.tran.find().forEach(doc => {
   print("cr_dr:", doc.cr_dr, " total:", doc.amount + doc.fee);
});

db.tran.countDocuments({ cr_dr: "D" });

print("Debit:", db.tran.countDocuments({ cr_dr: "D" }));
print("Credit:", db.tran.countDocuments({ cr_dr: "C" }));

let total = 0;
db.tran.find().forEach(doc => { total += doc.amount; });
print("Total Amount:", total);

["D","C"].forEach(type => {
   let sum = 0, count = 0;
   db.tran.find({ cr_dr: type }).forEach(doc => {
      sum += doc.amount;
      count++;
   });
   print(type, "Average:", sum / count);
});

["D","C"].forEach(type => {
   let sum = 0;
   db.tran.find({ cr_dr: type, amount: { $gte: 50 } }).forEach(doc => {
      sum += doc.amount;
   });
   print(type, "Total >=50:", sum);
});


db.orders.find({
   date: { $gte: ISODate("2021-01-01"), $lte: ISODate("2021-06-30") }
});

db.orders.insertMany( [ 
   { "_id": 0, "name": "Pepperoni", size: "small", "price": 19, 
     quantity: 10, date: ISODate( "2021-03-13T08:14:30Z" ) }])

db.orders.distinct("size").forEach(s => {
   print(s, ":", db.orders.countDocuments({ size: s }));
});


db.orders.distinct("size").forEach(s => {
   let total = 0;
   db.orders.find({ size: s }).forEach(doc => {
      total += doc.price * doc.quantity;
   });
   print(s, "Total Collection:", total);
});


db.orders.distinct("name", { size: "small" }).forEach(n => {
   print(n, ":", db.orders.countDocuments({ size: "small", name: n }));
});

let marchOrders = 0;
db.orders.find().forEach(doc => {
   if (doc.date.getMonth() + 1 === 3) { // getMonth() is 0-based
      marchOrders++;
   }
});
print("Total March Orders:", marchOrders);


let totalQty = 0;
db.orders.find().forEach(doc => {
   if (doc.date.getMonth() + 1 === 3 && doc.date.getFullYear() === 2021) {
      totalQty += doc.quantity;
   }
});
print("Total Quantity in March 2021:", totalQty);











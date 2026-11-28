# MySQL Commands

## Get First Name, Last Name, Email, Phone, and Start Date for All Members

```sql
SELECT CONCAT(UPPER(SUBSTRING(first_name, 1, 1)), SUBSTRING(first_name, 2)) AS 'First Name',
  CONCAT(UPPER(SUBSTRING(last_name, 1, 1)), SUBSTRING(last_name, 2)) AS 'Last Name',
  email AS 'Email',
  CONCAT("(", SUBSTRING(phone FROM -10 FOR 3), ") ", SUBSTRING(phone FROM -7 FOR 3), "‒", SUBSTRING(phone FROM -4 FOR 4)) AS "Phone Number",
  start_date AS 'Started On...'
FROM member
ORDER BY last_name;
```

---

## Get First and Last Name (as Name), Email, Phone, and Start Dates of All Members

```sql
SELECT CONCAT(CONCAT(UPPER(SUBSTRING(first_name, 1, 1)), SUBSTRING(first_name, 2)), " ",
  CONCAT(UPPER(SUBSTRING(last_name, 1, 1)), SUBSTRING(last_name, 2))) AS "Name",
  email AS 'Email',
  CONCAT("(", SUBSTRING(phone FROM -10 FOR 3), ") ", SUBSTRING(phone FROM -7 FOR 3), "‒", SUBSTRING(phone FROM -4 FOR 4)) AS "Phone Number",
  start_date AS 'Started On...'
FROM member;
```

---

## Get the Current Involvement Status, Along with First and Last Names, of All Members

```sql
SELECT CONCAT(CONCAT(UPPER(SUBSTRING(member.first_name, 1, 1)), SUBSTRING(member.first_name, 2)), " ",
  CONCAT(UPPER(SUBSTRING(member.last_name, 1, 1)), SUBSTRING(member.last_name, 2))) AS "Name",
  status.current AS "Current Status"
FROM member JOIN member_status JOIN status
WHERE member.id = member_status.member_id AND member_status.status_id = status.id;
```

---

## Get the First and Last Names of Currently-Active Members

**Note**: `status.current` may be `active`, `inactive`, or `terminated`.

```sql
SELECT CONCAT(CONCAT(UPPER(SUBSTRING(member.first_name, 1, 1)), SUBSTRING(member.first_name, 2)), " ",
  CONCAT(UPPER(SUBSTRING(member.last_name, 1, 1)), SUBSTRING(member.last_name, 2))) AS "Name",
  status.current AS "Current Status"
FROM member JOIN member_status JOIN status
WHERE member.id = member_status.member_id AND member_status.status_id = status.id AND status.current = 'active';
```

| Question | Join type | Why this join was chosen |
|---|---|---|
| 1. Shipments delayed over 2 days with carrier names | INNER JOIN | Only shipments that match a carrier are needed. |
| 2. Hubs with no outbound shipments | LEFT JOIN | Keeps every hub; a NULL shipment ID shows the hub sent nothing. |
| 3. Employees and their supervisors | SELF JOIN (LEFT) | Supervisors are in the same table; LEFT keeps the top manager. |
| 4. Shipment count for every customer | RIGHT JOIN | Keeps all customers, including those with zero shipments. |
| 5. Shipment details with customer and hubs | INNER JOIN | Every shipment has a matching customer, origin and destination. |
| 6. Shipments with no delivery events | LEFT JOIN | Keeps all shipments so that those without events can be filtered. |
| 7. Revenue for every carrier | RIGHT JOIN | Keeps all carriers, including unused ones. |
| 8. Customers in the same city | SELF JOIN (INNER) | Compares customers with each other; the ID condition avoids repeated pairs. |
| 9. Delivery event history with hub names | INNER JOIN | Only recorded events and their hubs are needed. |
| 10. Transit time from pickup to delivery | SELF JOIN (INNER) | Pairs two event rows of the same shipment. |

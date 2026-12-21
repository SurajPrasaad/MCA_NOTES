# RDBMS (MTCA23103) — Most Expected Differences (Hinglish)

> **Exam Tip:** University exams mein 3–5 marks ke "Differentiate between..." questions zaroor aate hain. Table format mein 4–5 clear points + 1 example likho!

---

## 1. File Processing System vs. DBMS
| Point | File System | DBMS |
| :--- | :--- | :--- |
| **Redundancy** | Bahut zyada duplicate data hota hai. | Normalization se duplicate data kam hota hai. |
| **Inconsistency** | Ek file update karne par doosri purani reh jaati hai. | Centralized data hone se consistency bani rehti hai. |
| **Sharing** | Multiple users ke saath share karna mushkil. | Concurrent access easily milta hai. |
| **Security & Recovery** | Weak security; manual backup. | Strong constraints + automatic crash recovery. |

## 2. Schema vs. Instance
| Point | Schema | Instance |
| :--- | :--- | :--- |
| **Matlab** | Database ka logical design / table structure. | Kisi time par table mein stored actual rows/data. |
| **Change** | Bahut kam change hota hai. | Har `INSERT`/`UPDATE`/`DELETE` par badalta hai. |
| **Example** | `STUDENT(Roll, Name)` | `(101, 'Aarav')` |

## 3. Logical vs. Physical Data Independence
| Point | Logical Data Independence | Physical Data Independence |
| :--- | :--- | :--- |
| **Matlab** | Conceptual schema change karne par External Views safe rahein. | Internal storage change karne par Conceptual schema safe rahe. |
| **Example** | Naya column add karna / table split karna. | Index add karna / disk storage change karna. |
| **Difficulty** | Achieve karna mushkil. | Achieve karna easy. |

## 4. RDBMS (SQL) vs. NoSQL
| Point | RDBMS | NoSQL |
| :--- | :--- | :--- |
| **Model** | Tables (rows & columns). | Document, Key-Value, Column, Graph. |
| **Schema** | Fixed / Predefined. | Flexible / Schema-less. |
| **Scaling** | Vertical (hardware badhao). | Horizontal (servers badhao). |
| **Consistency** | Strong (**ACID**). | Eventual (**BASE**). |

## 5. Strong Entity vs. Weak Entity
| Point | Strong Entity | Weak Entity |
| :--- | :--- | :--- |
| **Key** | Apni khud ki Primary Key hoti hai. | Sirf **Partial Key** hoti hai (Owner par depend). |
| **Participation** | Partial ya Total ho sakti hai. | Hamesha **Total Participation** hoti hai. |
| **Symbol** | Single rectangle, single diamond. | **Double rectangle**, **double diamond**. |

## 6. Specialization vs. Generalization
| Point | Specialization | Generalization |
| :--- | :--- | :--- |
| **Approach** | **Top-Down** (Superclass $\rightarrow$ Subclasses). | **Bottom-Up** (Entities $\rightarrow$ Superclass). |
| **Example** | `EMPLOYEE` $\rightarrow$ `ENGINEER`, `CLERK`. | `CAR`, `TRUCK` $\rightarrow$ `VEHICLE`. |

## 7. `SELECT` ($\sigma$) vs. `PROJECT` ($\pi$)
| Point | `SELECT` ($\sigma$) | `PROJECT` ($\pi$) |
| :--- | :--- | :--- |
| **Kaam** | **Rows** filter karta hai (Horizontal subset). | **Columns** select karta hai (Vertical subset). |
| **Duplicates** | Duplicates nahi bante. | **Automatically duplicates remove** karta hai. |

## 8. 3NF vs. BCNF (Most Important!)
| Point | 3NF | BCNF |
| :--- | :--- | :--- |
| **Rule ($X \rightarrow Y$)** | $X$ superkey ho **YA** $Y$ prime attribute ho. | **$X$ ka Superkey hona zaroori hai**. |
| **Strictness** | Kam strict. | Zyada strict (har BCNF 3NF hai, ulta nahi). |
| **Preservation** | Lossless + Dependency Preserving dono deta hai. | Lossless deta hai, par dependency preserve na bhi ho. |

## 9. Conflict Serializability vs. View Serializability (Most Important!)
| Point | Conflict Serializability | View Serializability |
| :--- | :--- | :--- |
| **Testing** | **Precedence Graph** se easily check hota hai (No cycle). | NP-Complete (check karna mushkil). |
| **Blind Writes** | Blind writes allow nahi karta. | **Blind Writes** ($W(X)$ without reading) allow karta hai. |
| **Relation** | Har Conflict Serializable = View Serializable. | Har View Serializable, Conflict nahi hota. |

## 10. Recoverable vs. Cascadeless vs. Strict Schedule
| Schedule | Rule | Cascading Rollback Rukta Hai? |
| :--- | :--- | :--- |
| **Recoverable** | $T_j$ tab commit kare jab $T_i$ (writer) commit ho. | Nahi |
| **Cascadeless** | $T_j$ tab read kare jab $T_i$ **commit** ho chuka ho. | **Haan** |
| **Strict** | $T_j$ na read kare na write jab tak $T_i$ commit/abort na ho. | **Haan** (easiest recovery) |

## 11. `WHERE` vs. `HAVING` (Most Important!)
| Point | `WHERE` | `HAVING` |
| :--- | :--- | :--- |
| **Filter** | `GROUP BY` se pehle **rows** filter karta hai. | `GROUP BY` ke baad **groups** filter karta hai. |
| **Aggregate** | `SUM`, `AVG`, `COUNT` use **nahi** kar sakte. | Aggregate functions use **kar sakte** hain. |

## 12. `DELETE` vs. `TRUNCATE` vs. `DROP` (Most Important!)
| Point | `DELETE` | `TRUNCATE` | `DROP` |
| :--- | :--- | :--- | :--- |
| **Type** | DML | DDL | DDL |
| **Removes** | Specific rows (`WHERE` ke saath) ya sab. | Saari rows (`WHERE` allowed nahi). | Saari rows + **Table structure**. |
| **Rollback** | **Haan** (rollback ho sakta hai). | **Nahi** (auto-commit). | **Nahi**. |

## 13. Simple Subquery vs. Correlated Subquery
| Point | Simple Subquery | Correlated Subquery |
| :--- | :--- | :--- |
| **Execution** | Inner query **ek baar** chalti hai. | Inner query outer ki **har row ke liye** chalti hai. |
| **Dependency** | Outer query se independent hoti hai. | Outer query ke column par depend karti hai. |

## 14. `IN` vs. `EXISTS` & `UNION` vs. `UNION ALL`
- **`IN`:** Values ki list se match karta hai (`NOT IN` mein `NULL` issue aata hai). **`EXISTS`:** Bas check karta hai subquery kam se kam 1 row de rahi hai ya nahi (`NULL` safe + fast for large subqueries).
- **`UNION`:** Duplicates **hatata** hai (slow). **`UNION ALL`:** Saari rows **rakhta** hai including duplicates (fast).

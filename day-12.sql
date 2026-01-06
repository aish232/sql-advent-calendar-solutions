-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

select sent_at, user_name
from 
(
select sent_at,sender_id
from 
  (
    select sent_at, sender_id, rank() over (PARTITION by sent_at order by message_count desc) as rnk 
    from (
    select cast(sent_at as date), sender_id, count(message_id) as message_count
    from npn_messages
    group by 1,2
    ) A
  ) where rnk = 1
) b left join npn_users c on b.sender_id = c.user_id
order by sent_at

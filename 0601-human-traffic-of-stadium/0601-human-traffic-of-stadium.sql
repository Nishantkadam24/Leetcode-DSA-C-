# Write your MySQL query statement below
select distinct s1.* from Stadium s1 , stadium s2 , stadium s3 where s1.people>=100 and  s2.people>=100 and  s3.people>=100 and (
  (s1.id + 1 = s2.id AND s1.id + 2 = s3.id)
  OR (s1.id - 1 = s2.id AND s1.id + 1 = s3.id)
  OR (s1.id - 2 = s2.id AND s1.id - 1 = s3.id)
)
ORDER BY s1.id;
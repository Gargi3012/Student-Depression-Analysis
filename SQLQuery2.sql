

select age,count(*) [Count] from [dbo].[Depression+Student+Dataset]
group by age
order by age desc

alter table [dbo].[Depression+Student+Dataset]
add Age_group varchar(max)


update [dbo].[Depression+Student+Dataset]
set Age_group =
case when age between 18 and 24 then 'A1'
Else case when age between 25 and 30 then 'A2'
else 'A3' end end


select Age_group,count(*) from [dbo].[Depression+Student+Dataset]
group by Age_group 
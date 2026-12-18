select m.model_name,count(a.request_id) as total_requests,avg(a.latency_ms) as average_latency from models m inner join api_requests a on m.model_id = a.model_id group by m.model_name;
select * from users where plan = 'pro';
select * from users where email like"%@gmail.com";
select * from models where extract(year from release_date) = 2024;
select * from experiments where accuracy is null;
select * from models where cost_per_1k_tokens between 0.001 and 0.01;
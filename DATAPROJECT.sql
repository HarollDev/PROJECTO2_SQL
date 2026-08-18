/*DataProject:LógicaConsultasSQL*/ 

--1. Crea el esquema de la BBDD.--
--2.Muestra los nombres de todas las películas con una clasificación por edades de ‘R’--
select rating as "Clasificación",film_id as "ID_pelicula", f.title as "Nombre_Pelicula"
from film f
where f.rating = 'R';

--Validaciones previas - Exploración tabla-- 
select * 
from film f;

--Validaciones previas - Recuento de los posibles registros-- 
select rating, Count(f.film_id )
from film f
group by rating;

---3.Encuentra los nombres de los actores que tengan un “actor_id” entre 30 y 40.--
select Actor_id, concat(a.first_name, a.last_name ) as "ActorName"
from actor a
where a.actor_id between 30 and 40;

--validación previa - Explorar la tabla 
select *
from actor a;

--4. Obtén las películas cuyo idioma coincide con el idioma original.--
select film_id as "CodePelicula", title as "NombrePelicula"
from film f 
where f.language_id = f.original_language_id;

--Valiaciones - Se explora la tabla y se identifica que  varios valores nulos. Se busca saber cuantos registros del atributo original_language_id tienen valor --
select *
from film f;

# 0 son los valores de la columna
select count(f.original_language_id)
from film f;

--5.Ordena las películas por duración de forma ascendente--

select  f.title as "NombrePelicula",f.length as "Duración_Min"
from film f
order by "Duración(Min)";

-- 6.Encuentra el nombre y apellido de los actores que tengan ‘Allen’ en su apellido--
select concat(a.first_name,' ',a.last_name ) as "NombreAppellido"
from actor a
where a.last_name  ilike '%allen%';

--7. Encuentra la cantidad total de películas en cada clasificación de la tabla “film” y muestra la clasificación junto con el recuento.--
select rating as "Clasificación", Count(f.film_id ) as "Nº Pelicula"
from film f
group by rating;

--8. Encuentra el título de todas las películas que son ‘PG-13’ o tienen una duración mayor a 3 horas en la tabla film--

select rating as "Clasicación" ,f.title as "NombrePelicula", length as "Duración_Min"
from film f 
where f.film_id IN (
	select f.film_id 
	from film f
	where f.rating ='PG-13' AND f.length > 180)
order by f.length desc;

--9. Encuentra la variabilidad de lo que costaría reemplazar las películas--

select 
Round(avg(replacement_cost),2) as "Promedio_CosteRemplazo"
,round(variance(replacement_cost),2) as "Variabilidad_CosteRemplazo",
Round(stddev(replacement_cost),2) as "DesviacionEstandar_CosteRemplazo"
from film;

/*Para poder entender la variabilidad hay que ver la desviación que hay del promedio que se desvia alredeador  de 6 puntos del promedio*/ 

--10. Encuentra la mayor y menor duración de una película de nuestra BBDD--
select max (Length)"MayorDuraciónPelicula(Min)",min(length) as "MenorDuraciónPelicula_Min"
from film f; 

--11. Encuentra lo que costó el antepenúltimo alquiler ordenado por día.--
select 
	r.rental_id as "Cod_Alquiler", 
	r.rental_date as "Fecha_Alquiler",
	p.amount as "PrecioAlquiler"
from rental r
inner join payment p 
on p.rental_id = r.rental_id 
order by r.rental_date desc
limit 1
offset 2;

--12. Encuentra el título de las películas en la tabla “film” que no sean ni ‘NC17’ ni ‘G’ en cuanto a su clasificación.--

select f.rating as "Clasificación", f.title as "TituloPelicula"
from film f
where  f.rating not in ('NC-17','G')
order by f.rating;

-- 13 Encuentra el promedio de duración de las películas para cada clasificación de la tabla film y muestra la clasificación junto con el promedio de duración---

select rating as "Clasificación", round(avg(f.length),2) as "PromedioDuracionMin"
from film f
group by f.rating 
order by f.rating;

--14  Encuentra el título de todas las películas que tengan una duración mayor a 180 minutos.--
select f.film_id as "Cod_Pelicula" ,f.title as "Nombre_Pelicula" , f.length as "Duracion_Min"
from film f
where f.length >180
order by f.length desc;

-- 15  ¿Cuánto dinero ha generado en total la empresa?--

select round(Sum(p.amount),2) as "TotalDineroGenerado"
from payment p;

/*Se suma la columna amount de la tabla payment, ya que representa los pagos realizados por los clientes. El resultado muestra el total de dinero generado por la empresa.*/

-- 16. Muestra los 10 clientes con mayor valor de id.--

select c.customer_id as "CodCliente", concat(c.first_name,' ',c.last_name) as "NombreClientes"
from customer c
order by c.customer_id  desc
limit 10;

-- 17. Encuentra el nombre y apellido de los actores que aparecen en la película con título ‘Egg Igby’.--

select 
 f.film_id as "Cod_Pelicula",
 f.title as "Nombre_Pelicula",
Concat(a.first_name,' ',a.last_name) as "Nombre_Actor"
from film f
inner join film_actor fa
 on f.film_id = fa.film_id 
inner join actor a
 on fa.actor_id = a.actor_id
where f.title ='EGG IGBY';

--Se extraen el listado de actores que participan en la pelicula . Antes de ello se reviso que hubiesen peliculas con EGG como paso exploratorio--
select *
from film f 
where f.title ilike '%EGG%';

-- 18. Selecciona todos los nombres de las películas únicos.--

select distinct (title) as "Nombre_Peliculas_Unicos"
from film f;

-- 19. Encuentra el título de las películas que son comedias y tienen una duración mayor a 180 minutos en la tabla “film”.-- 
select c.name as "Genero",f.film_id as "Cod_Pelicula",f.title as "Nombre_Pelicla",f.length as "Duracion(Min)"
from film f 
inner join film_category fc
 on f.film_id = fc.film_id 
inner join category c 
 on fc.category_id  = c.category_id 
where c.name = 'Comedy' and f.length > 180
order by f.length desc;

-- 20.Encuentra las categorías de películas que tienen un promedio de duración superior a 110 minutos y muestra el nombre de la categoría junto con el promedio de duración--
select  c.name as "Categoria",round(AVG(f.length),2) as "Duracion_Promedio"
from film f
inner join film_category fc
 	on f.film_id = fc.film_id 
inner join category c 
	on fc.category_id  = c.category_id 
group by c.name
having AVG(f.length)>110
order by "Duracion_Promedio" desc;

-- 21. ¿Cuál es la media de duración del alquiler de las películas? --
select DATE_TRUNC('second',Avg(r.return_date - r.rental_date)) as  "Alquiler_Duracion (días-horas-min-seg)"
from rental r
where r.return_date is not null ;

/*Se lanza consultas para validar que las columnas:"return_date" y "rental_date" tengan valores. Vemos que return_date tiene casos en los que no tiene data  .*/
select *
from rental r
where r.return_date is null;

--22. Crea una columna con el nombre y apellidos de todos los actores y actrices. ---
select actor_id,a.first_name, a.last_name , concat(a.first_name,' ',a.last_name ) as "Nombre_Completo_Actor"
from actor a;

---23. Números de alquiler por día, ordenados por cantidad de alquiler de forma descendente.---
select cast(r.rental_date as date) as "Fecha_alquiler",count(r.rental_id ) as "Nº de Alquileres"
from rental r
group by cast(r.rental_date as date)
order by "Nº de Alquileres" desc;

/* CAST para poder transformar el rental_date solo en formato fecha */
--24. Encuentra las películas con una duración superior al promedio.--

select f.film_id, f.title, f.length as "Duracion(Min)"
from film f
where f.length > (
	select AVG(length)
	from film )
order by "Duracion(Min)" desc;

-- 25. Averigua el número de alquileres registrados por mes.-- 
select to_char(r.rental_date,'YYYY-MM'), count(r.rental_id) as "Nº Alquileres"
from rental r 
group by  to_char(r.rental_date,'YYYY-MM')
order by "Nº Alquileres" desc;

---26.select round(AVG(p.amount),2) as "Promedio_Pagos", round(stddev(p.amount),2) as "Desviacion_Pagos",round(variance(p.amount ),2)as "Varianza_Pagos"

select round(AVG(p.amount),2) as "Promedio_Pagos", round(stddev(p.amount),2) as "Desviacion_Pagos",round(variance(p.amount ),2)as "Varianza_Pagos"
from payment p;

---27. ¿Qué películas se alquilan por encima del precio medio? --- 

select f.film_id as "Cod_Pelicula", f.title as "Nombre_Pelicula", f.rental_rate as "Precio"
from film f 
where f.rental_rate > (
	select avg(rental_rate)
	from film)
order by f.rental_rate desc;

--- 28. Muestra el id de los actores que hayan participado en más de 40 películas.---
select actor_id as "Cod_Actor",count(a.actor_id) as "Nº Peliculas"
from film_actor a
group by a.actor_id
having count(a.actor_id) > 40;

---29.Obtener todas las películas y, si están disponibles en el inventario, mostrar la cantidad disponible.--- 

select f.title as "Nombre_Pelicula" , count(i.inve) as "Recuento_Iventario"
from film f
left join inventory i
	on f.film_id = i.film_id
group by f.film_id
order by "Recuento_Iventario";

---30. Obtener los actores y el número de películas en las que ha actuado.---

select a.actor_id as "Cod_Actor", concat (a.first_name,' ',a.last_name) as "Nombre_Completo_Actor",count(fa.film_id ) as "Nº Peliculas"
from actor a
left join film_actor fa
	on a.actor_id  = fa.actor_id 
group by 
	a.actor_id
order by "Nº Peliculas" desc;

--31. Obtener todas las películas y mostrar los actores que han actuado en ellas, incluso si algunas películas no tienen actores asociados.--
select  f.film_id,f.title,fa.actor_id as "Cod_Actor", concat(a.first_name,' ',a.last_name) as "Nombre_Completo_Actor"
from film f
left join film_actor fa
	on f.film_id = fa.film_id 
left join actor a
	on fa.actor_id =a.actor_id
order by f.film_id;

--32. Obtener todos los actores y mostrar las películas en las que han actuado, incluso si algunos actores no han actuado en ninguna película.--
select a.actor_id,concat(a.first_name,' ',a.last_name) as "Nombre_Completo_Actor",fa.film_id, f.title as "Nombre_Pelicula"
from actor a
left join film_actor fa 
	on fa.actor_id = a.actor_id
left join film f
	on fa.film_id = f.film_id 
order by a.actor_id;

--33.Obtener todas las películas que tenemos y todos los registros de alquiler.--

select f.title as "Nombre_Pelicula", r.rental_id as "Cod_Alquiler"
 from film f
 left join inventory i
 	on f.film_id = i.film_id 
 left join rental r 
 	on i.inventory_id  = r.inventory_id
 order by f.title ;

---34. Encuentra los 5 clientes que más dinero se hayan gastado con nosotros.---

 select c.customer_id as "Cod_Cliente",concat(c.first_name,' ',c.last_name) as "Nombre_Completo_Cliente", SUM(p.amount) as "Cantidad_total_Pagos"
 from customer c
 inner join payment p 
 	on c.customer_id = p.customer_id 
 group by c.customer_id
order by "Cantidad_total_Pagos" desc
limit 5;

--35. Selecciona todos los actores cuyo primer nombre es 'Johnny'.--
select a.actor_id as "Cod_Actor",a.first_name as "Nombre_Actor",a.last_name as "Apellidos_Actor"
from Actor a
where a.first_name  ilike 'Johnny%';

--36.Renombra la columna “first_name” como Nombre y “last_name” como Apellido.--
select 
	a.first_name  as "Nombre", 
	a.last_name as "Apellido"
from actor a;

--37.Encuentra el ID del actor más bajo y más alto en la tabla actor--
select MIN(a.actor_id )as "ID_Actor_Mas_Bajo", MAX(a.actor_id) as "ID_Actor_Mas_Alto"
from actor a;

--38. Cuenta cuántos actores hay en la tabla “actor”.--
select count(a.actor_id) as "Number_Actors"
from actor a;

--39. Selecciona todos los actores y ordénalos por apellido en orden ascendente.--
select 
	a.first_name  as "Nombre", 
	a.last_name as "Apellido"
from actor a
order by a.last_name;

--40. Selecciona las primeras 5 películas de la tabla “film”.--
select f.film_id as "Cod_Pelicula" , f.title as "Nombre_Pelicula"
from film f
order by f.film_id
limit 5;

--41. Agrupa los actores por su nombre y cuenta cuántos actores tienen el mismo nombre. ¿Cuál es el nombre más repetido? --
select a.first_name as "Nombre_Actor", count(a.actor_id) as "Recuento_Nombre"
from actor a
group by a.first_name
order by "Recuento_Nombre" desc;
/* Hay 3 nombres más repetidos con frecuencia de 4 . KENNETH, PENELOPE, JULIA */

--42. Encuentra todos los alquileres y los nombres de los clientes que los realizaron.--
 select  r.rental_id , r.rental_date, c.customer_id, concat(c.first_name, ' ',c.last_name ) as "Nombre_Completo_Cliente"
 from rental r
 inner join customer c 
 	on r.customer_id = c.customer_id
 order by  r.rental_date;

--43. Muestra todos los clientes y sus alquileres si existen, incluyendo aquellos que no tienen alquileres.--
select 
	c.customer_id as "Cod_Cliente", 
	concat(c.first_name,' ',c.last_name) as "Nombre_Cliente",
	r.rental_id AS "Cod_Alquiler",
    r.rental_date AS "Fecha_Alquiler",
	f.title as "Nombre_Pelicula_Alquilada"
from customer c
left join rental r
	on c.customer_id = r.customer_id 
left join inventory i
	on r.inventory_id  = i.inventory_id 
left join film f 
	on i.film_id = f.film_id 
order by "Nombre_Cliente";

--44. Realiza un CROSS JOIN entre las tablas film y category. ¿Aporta valor esta consulta? ¿Por qué? Deja después de la consulta la contestación.--
select * 
from film f
cross join category c;

/* En este caso no aporta mucho valor la información dado que lo que hace es visualizar cada linea de pelicula con cada una de las categorias*/

-- 45. Encuentra los actores que han participado en películas de la categoría 'Action'.--
select  distinct c.name as "Genero", a.actor_id as "Cod_Actor", concat(a.first_name ,' ',a.last_name) as "Nombre_Actor_Completo"
from actor a 
inner join film_actor fa
	on a.actor_id = fa.actor_id 
inner join film f 
	on fa.film_id = f.film_id 
inner join film_category fc 
	on f.film_id =fc.film_id 
inner join category c 
	on fc.category_id = c.category_id 
where c.name ='Action';

-- 46. Encuentra los actores que han participado en películas de la categoría 'Action'.-
select *
from actor a 
left join film_actor fa 
on a.actor_id = fa.actor_id
where fa.actor_id is null;


--47. Selecciona el nombre de los actores y la cantidad de películas en las que han participado.--
select a.actor_id as "COD_ACTOR", concat(a.first_name,' ',a.last_name ) as "NOMBRE_COMPLETO_ACTOR", count(distinct f.title) as "Nº_PELICULA"
from actor a
left join film_actor fa 
	on a.actor_id  = fa.actor_id 
left join film f 
	on fa.film_id = f.film_id 
group by a.actor_id
order by "Nº_PELICULA" desc;

--48. Crea una vista llamada “actor_num_peliculas” que muestre los nombres de los actores y el número de películas en las que han participado.--
create view actor_number_peliculas as 
select a.actor_id as "COD_ACTOR", concat(a.first_name,' ',a.last_name ) as "NOMBRE_COMPLETO_ACTOR", count(distinct f.title) as "Nº_PELICULA"
from actor a
left join film_actor fa 
	on a.actor_id  = fa.actor_id 
left join film f 
	on fa.film_id = f.film_id 
group by a.actor_id
order by "Nº_PELICULA" desc;

/* validación creación vista*/

SELECT *
FROM actor_number_peliculas
ORDER BY "Nº_PELICULA" DESC;

--49. Calcula el número total de alquileres realizados por cada cliente.--

select concat(c.first_name,' ',c.last_name) as "Nombre_Completo_Cliente", count(r.rental_id) as "Num_Alquileres"
from customer c 
left join rental r 
	on c.customer_id = r.customer_id
group by "Nombre_Completo_Cliente"
order by "Num_Alquileres" desc;

--50. Calcula la duración total de las películas en la categoría 'Action'.--
select c.name as "Genero_Pelicula" ,sum(f.length) as "Duration(Min)" 
from film f 
left join film_category fc 
	on f.film_id = fc.film_id 
left join category c 
	on fc.category_id = c.category_id
group by c.name
having c.name = 'Action';

--51. Crea una tabla temporal llamada “cliente_rentas_temporal” para almacenar el total de alquileres por cliente.--

create temp table cliente_rentas_temporal as 
select concat(c.first_name,' ',c.last_name) as "Nombre_Completo_Cliente", count(r.rental_id) as "Num_Alquileres"
from customer c 
left join rental r 
	on c.customer_id = r.customer_id
group by "Nombre_Completo_Cliente"
order by "Num_Alquileres" desc;

/* Validación tabla temporal */

SELECT *
FROM cliente_rentas_temporal;

--52. Crea una tabla temporal llamada “peliculas_alquiladas” que almacene las películas que han sido alquiladas al menos 10 veces.--

create temporary table peliculas_alquiladas as
select  f.film_id as "Cod_Pelicula" ,f.title as "Nombre_Peliculas",count(r.rental_id)  as "Num_alquileres"
from rental r
inner join inventory i 
	on r.inventory_id = i.inventory_id 
inner join film f 
	on i.film_id  = f.film_id
group by f.film_id ,f.title
having count(r.rental_id) >= 10
order by  "Num_alquileres" desc;

/* Validación tabla temporal */
SELECT *
FROM peliculas_alquiladas;

--53. Encuentra el título de las películas que han sido alquiladas por el cliente con el nombre ‘Tammy Sanders’ y que aún no se han devuelto. Ordena los resultados alfabéticamente por título de película.--
select concat(c.first_name,' ',c.last_name) as "Nombre_Completo_Cliente",f.title as "Nombre_pelicula_Sin_Devolución"
from customer c 
inner join rental r
	on c.customer_id = r.customer_id
inner join inventory i
	on r.inventory_id  = i.inventory_id 
inner join film f 
	on i.film_id = f.film_id 
where concat(c.first_name,' ',c.last_name) ilike '%Tammy Sanders%' and r.return_date is null	
order by f.title;

-- 54. Encuentra los nombres de los actores que han actuado en al menos una película que pertenece a la categoría ‘Sci-Fi’. Ordena los resultados alfabéticamente por apellido --

select distinct c.name as "Genero", concat(a.first_name ,' ',a.last_name) as "Nombre_Actor_Completo"
from actor a 
inner join film_actor fa
	on a.actor_id = fa.actor_id 
inner join film f 
	on fa.film_id = f.film_id 
inner join film_category fc 
	on f.film_id =fc.film_id 
inner join category c 
	on fc.category_id = c.category_id 
where c.name ='Sci-Fi'
order by "Nombre_Actor_Completo";

/* 55. Encuentra el nombre y apellido de los actores que han actuado en películas que se alquilaron después de que la película ‘Spartacus
Cheaper’ se alquilara por primera vez. Ordena los resultados alfabéticamente por apellido. */

select distinct concat(a.first_name,' ' ,a.last_name) 
from actor a 
inner join film_actor fa 
	on a.actor_id = fa.actor_id 
inner join film f 
	on fa.film_id =f.film_id 
inner join inventory i 
	on f.film_id = i.film_id 
inner join rental r 
	on i.inventory_id = r.inventory_id 
where r.rental_date >(select min (r.rental_date)
from rental r
inner join inventory i
	on r.inventory_id = i.inventory_id 
inner join film f 
	on i.film_id = f.film_id
where f.title ilike '%Spartacus Cheaper%'); 

-- 56. Encuentra el nombre y apellido de los actores que no han actuado en ninguna película de la categoría ‘Music’.--

select a.actor_id as "Cod_Actor", concat(a.first_name,'',a.last_name ) as "Nombre_Completo_Actor"
from actor a
where not exists (
select *
from film_actor fa
inner join film_category fc 
	on fa.film_id = fc.film_id 
inner join category c 
	on fc.category_id = c.category_id 
where fa.actor_id = a.actor_id and C.name = 'Music');

-- 57. Encuentra el título de todas las películas que fueron alquiladas por más de 8 días.

with Alquileres_mayor8d as (
	select r.rental_id,r.inventory_id , date_part('days',(r.return_date - r.rental_date)) as "Dias_Alquiler"
	from rental r 
	where r.return_date is not null and date_part('days',(r.return_date - r.rental_date))> 8
)
select distinct  f.title as "Nombre_Peliculas", am."Dias_Alquiler"
from Alquileres_mayor8d am
inner join inventory i 
	on am.inventory_id = i.inventory_id 
inner join film f
	on i.film_id = f.film_id
order by "Dias_Alquiler" desc;

-- 58. Encuentra el título de todas las películas que son de la misma categoría que ‘Animation’.

select c.name as "Genero_Pelicula" , f.title  as "Nombre_Pelicula"
from film f 
inner join film_category fc 
	on f.film_id = fc.film_id 
inner join category c 
	on fc.category_id = c.category_id
where c.name = 'Animation'; 

--59. Encuentra los nombres de las películas que tienen la misma duración que la película con el título ‘Dancing Fever’. Ordena los resultados alfabéticamente por título de película.--
select f.title as "Nombre_Pelicula" 
from film f
where f.length = (
	select f2.length 
	from film f2
	where f2.title = 'DANCING FEVER')
order by f.title;

--60.Encuentra los nombres de los clientes que han alquilado al menos 7 películas distintas. Ordena los resultados alfabéticamente por apellido.

with peliculas_distintas_clientes as (
	select distinct r.customer_id, i.film_id
	from rental r
	inner join inventory i
		on r.inventory_id = i.inventory_id), 
clientes_con7_peliculas as (
	 select pdc.customer_id, count(film_id) as total_peliculas_distintas
	 from peliculas_distintas_clientes pdc 
	 group by pdc.customer_id
	 having count(film_id)> 7)
 select c.customer_id as "Cod_Cliente", concat(c.first_name, ' ',c.last_name) as "Nombre_Completo_Clientes", f.title as "Nombre_pelicula"
 from clientes_con7_peliculas cp 
 inner join customer c 
 	on cp.customer_id = c.customer_id 
 inner join peliculas_distintas_clientes pdc
 	on cp.customer_id =pdc.customer_id 
 inner join film f
 	on pdc.film_id = f.film_id 
 order by c.last_name;

--61. Encuentra la cantidad total de películas alquiladas por categoría y muestra el nombre de la categoría junto con el recuento de alquileres.-- 

with alquiler_nombrePeliculas as (select r.rental_id ,i.inventory_id, f.film_id ,f.title 
from rental r
inner join inventory i 
	on r.inventory_id = i.inventory_id
inner join  film f 
	on i.film_id = f.film_id)
select fc.category_id, c.name, count( anp.rental_id ) as "Num_Alquileres"
from alquiler_nombrePeliculas anp
inner join film_category fc 
on anp.film_id = fc.film_id 
inner join category c 
on fc.category_id = c.category_id 
group by fc.category_id,c.name
order by "Num_Alquileres";

-- 62. Encuentra el número de películas por categoría estrenadas en 2006.--
 with Peliculas2006  as (
	 select *
	from film f
	where f.release_year =2006)
select c.name as "Genero", count(pe.film_id) as "Num_Peliculas"
from Peliculas2006 pe
inner join film_category fc 
	on pe.film_id = fc.film_id 
inner join category c 
	on fc.category_id = c.category_id 
group by c.name
order by "Num_Peliculas"; 

--63. Obtén todas las combinaciones posibles de trabajadores con las tiendas que tenemos.--

select s.staff_id as "Cod_trabajador",concat(s.first_name,' ',s.last_name) as "Nombre_Completo_Staff", st.store_id as "Cod_tienda"
from staff s
cross join store st
order by s.staff_id;

-- 64. Encuentra la cantidad total de películas alquiladas por cada cliente y muestra el ID del cliente, su nombre y apellido junto con la cantidad de películas alquiladas.--
select r.customer_id as "Cod_Cliente", concat(c.first_name,' ', c.last_name) as "Nombre_Completo_Cliente", count(r.rental_id ) as "Num_Peliculas_Alquiladas"
from customer c 
inner join rental r 
	on c.customer_id = r.customer_id 
inner join inventory i 
	on r.inventory_id = i.inventory_id 
inner join film f 
	on i.film_id = f.film_id 
group by r.customer_id, concat(c.first_name,' ', c.last_name)
order by "Num_Peliculas_Alquiladas" desc;




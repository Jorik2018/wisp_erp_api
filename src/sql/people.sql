-- name: PeopleList :many
SELECT
  id_dir id,
  nombre names,
  sexo sex
FROM
  drt_personanatural people
WHERE
  id_dir = ?
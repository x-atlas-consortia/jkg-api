// Called by the /concepts/<id>/terms endpoint

WITH
  $concept_id AS concept_id,
  $sablist AS sablist,
  $ttylist AS ttylist
// filter on concept_id
MATCH(c:Concept{id:concept_id})-[r:CODE]->(t:Term)
WHERE
// filter on SABs of CODE rels by the SAB part of the codeid
  CASE
    WHEN sablist=[] THEN 1=1 ELSE SPLIT(r.codeid,':')[0] IN sablist END
AND
  // filter on ttys
  CASE
    WHEN ttylist=[] THEN 1=1 ELSE r.tty in ttylist END
WITH concept_id, r.sab as sab, r.codeid AS codeid, r.def AS def, r.tty AS tty
  ORDER BY r.codeid
WITH concept_id, COLLECT(DISTINCT{sab:sab,codeid:codeid,def:def,tty:tty}) AS terms
RETURN {concept_id:concept_id,terms:terms} AS terms

open Graph
open Tools
(*open Gfile
open Printf
open Queue*)

(* explorer(graphe G, sommet s)
      marquer le sommet s
      afficher(s)
      pour tout sommet t voisin du sommet s
            si t n'est pas marqué alors
                   explorer(G, t) *)

(*PARCOURS DFS*)

let arcs_positifs g n =
  let liste = out_arcs g n in
  let rec loop l acu =
    match l with
      | [] -> []
      | a::rest -> if a.lbl <= 0 then loop rest acu else loop rest (a::acu)
  in

  loop liste []

let rec chemin g s p acu = 
  let arcs = (arcs_positifs g s) in

    let rec aux g p acu arcs =
      match arcs with 
        | [] -> []
        | a::_ when a.tgt = p -> List.rev (a :: acu)  
        | a::rest -> if (arcs_positifs g a.tgt) = [] then aux g p acu rest else chemin g (a.tgt) p (a::acu)
    in

  aux g p acu arcs
;;

let rec min liste acu =
  match liste with
  | [] -> acu
  | a::rest -> if a.lbl > acu then min rest acu else min rest a.lbl


let rec modif g gres c delta =
  match c with
  | [] -> gres
  | a::rest -> let arc = find_arc g (a.src) (a.tgt) in
    match arc with
     | None -> let gres2 = new_arc gres {src = a.tgt ; tgt = a.src ; lbl = a.lbl + delta} in modif g gres2 rest delta
     | Some b -> let gres3 = add_arc gres b.src b.tgt delta in modif g gres3 rest (-delta)

let ford_fulkerson graph s p =
  (*Flot nul*)  
  let gres = graph in
  (* Dans notre cas, la source est toujours le node 0
  et le puit est toujours le dernier node *)


  let rec loop g gres s p =
    let c = chemin gres s p [] in
    match c with
    | [] -> gres
    | c -> let mini = min c max_int in
      let gres2 = modif g gres c mini in
      loop g gres2 s p
  in

  loop graph gres s p
      
;;
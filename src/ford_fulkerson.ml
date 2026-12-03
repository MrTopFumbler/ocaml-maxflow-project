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


let rec chemin g s p acu = 
  let arcs = (out_arcs g s) in

    let rec aux g p acu arcs =
      match arcs with 
        | [] -> failwith "Source doesn't have arcs!"
        | a::_ when a.tgt = p -> List.rev (a :: acu)  
        | a::rest -> if (out_arcs g a.tgt) = [] then aux g p acu rest else chemin g (a.tgt) p (a::acu)
    in

  aux g p acu arcs
;;

let rec min liste acu =
  match liste with
  | [] -> acu
  | a::rest -> if a.lbl > acu then min rest acu else min rest a.lbl

let ford_fulkerson graph s p =
  (*Flot nul*)  
  let gres = graph
  (* Dans notre cas, la source est toujours le node 0
  et le puit est toujours le dernier node *)
  let rec loop g s p =
    let c = chemin g s p [] in
    let mini = min c max_int in
    (* Gres -mini à l'endroit, +mini à l'envers pour chaque arc *)

;;
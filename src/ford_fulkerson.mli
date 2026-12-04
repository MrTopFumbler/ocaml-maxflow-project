open Graph

val chemin: int graph -> int -> int -> int arc list -> int arc list
val ford_fulkerson: int graph -> id -> id -> int graph
val min: 'a arc list -> 'a -> 'a
val modif: int graph -> int graph -> int arc list -> int -> int graph
val arcs_positifs: int graph -> id -> int arc list
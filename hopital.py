import heapq
import math
import networkx as nx
import matplotlib.pyplot as plt

# =========================
# GRAPH
# =========================
graphe = {
    "start": [("A", 2), ("B", 5)],
    "A": [("C", 2), ("D", 4)],
    "B": [("D", 1), ("E", 7)],
    "C": [("F", 3)],
    "D": [("F", 2)],
    "E": [("F", 3)],
    "F": []
}

heuristique = {
    "start": 6,
    "A": 4,
    "B": 4,
    "C": 2,
    "D": 2,
    "E": 3,
    "F": 0
}

# =========================
# A*
# =========================
def astar_research(depart, objectif):
    open_list = []
    heapq.heappush(open_list, (heuristique[depart], 0, depart, [depart]))

    g_score = {depart: 0}
    closed = set()

    while open_list:
        f, g, node, path = heapq.heappop(open_list)

        if node == objectif:
            return path, g

        if node in closed:
            continue

        closed.add(node)

        for voisin, cout in graphe[node]:
            tentative_g = g + cout

            if voisin not in g_score or tentative_g < g_score[voisin]:
                g_score[voisin] = tentative_g
                f_score = tentative_g + heuristique[voisin]

                heapq.heappush(open_list, (f_score, tentative_g, voisin, path + [voisin]))

    return None, math.inf

# =========================
# URGENCES
# =========================
urgences = {
    "Accident A": "C",
    "Accident B": "E",
    "Accident C": "F"
}

resultats = []

print("\n===== RESULTATS TERMINAL =====\n")

for nom, dest in urgences.items():
    chemin, cout = astar_research("start", dest)
    resultats.append((nom, chemin, cout))

    print(nom)
    print("Chemin:", " → ".join(chemin))
    print("Temps:", cout)
    print("----------------------")

resultats.sort(key=lambda x: x[2])

print("\n✔ PRIORITE:", resultats[0][0])

# =========================
# GRAPH
# =========================
G = nx.Graph()

edge_weights = {}

for node, voisins in graphe.items():
    for v, w in voisins:
        G.add_edge(node, v)
        edge_weights[(node, v)] = w

pos = nx.spring_layout(G, seed=6)

plt.figure(figsize=(10,7))

# =========================
# DRAW NODES + h(n)
# =========================
nx.draw(
    G,
    pos,
    with_labels=False,
    node_color="lightblue",
    node_size=2500
)

for node in G.nodes():
    x, y = pos[node]

    plt.text(
        x,
        y,
        f"{node}\n h={heuristique.get(node, 0)}",
        fontsize=10,
        ha='center',
        va='center',
        fontweight='bold',
        bbox=dict(facecolor="white", alpha=0.7)
    )

# =========================
# DRAW EDGES + weights (1,2,5)
# =========================
nx.draw_networkx_edge_labels(G, pos, edge_labels=edge_weights)

colors = ["red", "green", "orange"]

# =========================
# DRAW PATHS + REAL g(n)
# =========================
for i, (nom, chemin, cout) in enumerate(resultats):

    edges = list(zip(chemin, chemin[1:]))

    nx.draw_networkx_edges(
        G,
        pos,
        edgelist=edges,
        width=3,
        edge_color=colors[i]
    )

    # ---- حساب g الحقيقي ----
    g_real = 0

    for j, node in enumerate(chemin):
        x, y = pos[node]

        if j > 0:
            prev = chemin[j - 1]

            for v, w in graphe[prev]:
                if v == node:
                    g_real += w
                    break

        plt.text(
            x,
            y - 0.15,
            f"g={g_real}",
            fontsize=8,
            color="darkred",
            ha='center'
        )

# =========================
# RESULTS PANEL
# =========================
text = "RESULTATS A*\n\n"
for i, (nom, chemin, cout) in enumerate(resultats, 1):
    text += f"{i}) {nom}\n"
    text += f"{' → '.join(chemin)} ({cout})\n\n"

plt.gcf().text(
    0.78, 0.7,
    text,
    fontsize=10,
    bbox=dict(facecolor="white", alpha=0.9)
)

plt.title("A* Multi-Urgences - g(n) réel & h(n)")
plt.show()
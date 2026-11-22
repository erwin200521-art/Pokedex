import '../entities/pokemon_detail.dart';

/// Construye el árbol evolutivo a partir de las aristas de una cadena
/// (RF-DET-04). Devuelve `null` si no hay aristas: la especie no evoluciona.
EvolutionNode? buildEvolutionTree(List<EvolutionLink> links) {
  if (links.isEmpty) return null;

  final targets = links.map((l) => l.toId).toSet();
  final roots = links.where((l) => !targets.contains(l.fromId)).toList();
  if (roots.isEmpty) return null;

  final root = roots.first;
  final visited = <int>{};

  EvolutionNode build(int id, String name, EvolutionRequirement? requirement) {
    visited.add(id);
    final children = <EvolutionNode>[];
    for (final link in links.where((l) => l.fromId == id)) {
      if (visited.contains(link.toId)) {
        continue; // evita ciclos por datos corruptos
      }
      children.add(build(link.toId, link.toName, link.requirement));
    }
    return EvolutionNode(
      speciesId: id,
      name: name,
      requirement: requirement,
      children: children,
    );
  }

  return build(root.fromId, root.fromName, null);
}

import { IMPOSSIBLE, VersionInfo } from '@start9labs/start-sdk'

export const current = VersionInfo.of({
  version: '0.56.1:3',
  releaseNotes: {
    en_US:
      'Fixes a crash that could stop the node from starting. After an unclean shutdown, go-quai could try to use a block it no longer had on disk and shut itself down, over and over. The node now skips that block and keeps running.',
    es_ES:
      'Corrige un fallo que podía impedir que el nodo arrancara. Tras un apagado incorrecto, go-quai podía intentar usar un bloque que ya no tenía en disco y cerrarse, una y otra vez. Ahora el nodo omite ese bloque y sigue funcionando.',
    de_DE:
      'Behebt einen Absturz, der den Start des Knotens verhindern konnte. Nach einem unsauberen Herunterfahren konnte go-quai versuchen, einen Block zu verwenden, den es nicht mehr auf der Festplatte hatte, und sich immer wieder beenden. Der Knoten überspringt diesen Block nun und läuft weiter.',
    pl_PL:
      'Naprawia awarię, która mogła uniemożliwić uruchomienie węzła. Po nieprawidłowym zamknięciu go-quai mógł próbować użyć bloku, którego nie miał już na dysku, i zamykać się w kółko. Węzeł pomija teraz taki blok i działa dalej.',
    fr_FR:
      "Corrige un plantage qui pouvait empêcher le nœud de démarrer. Après un arrêt brutal, go-quai pouvait tenter d'utiliser un bloc qu'il n'avait plus sur le disque et s'arrêter, encore et encore. Le nœud ignore désormais ce bloc et continue de fonctionner.",
  },
  migrations: {
    up: async ({ effects }) => {},
    down: IMPOSSIBLE,
  },
})

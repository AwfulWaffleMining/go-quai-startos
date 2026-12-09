import { IMPOSSIBLE, VersionInfo } from '@start9labs/start-sdk'

export const current = VersionInfo.of({
  version: '0.57.1:3',
  releaseNotes: {
    en_US:
      'Required update. Updates go-quai to v0.57.1, which supports the Polaris network upgrade. Earlier versions of this package stop syncing at a fixed block and never pass it, however often they are restarted or resynced. Also fixes a crash that could stop the node from starting after an unclean shutdown.',
    es_ES:
      'Actualización necesaria. Actualiza go-quai a la v0.57.1, compatible con la actualización de red Polaris. Las versiones anteriores de este paquete dejan de sincronizarse en un bloque fijo y nunca lo superan, por muchas veces que se reinicien o se vuelvan a sincronizar. También corrige un fallo que podía impedir que el nodo arrancara tras un apagado incorrecto.',
    de_DE:
      'Erforderliches Update. Aktualisiert go-quai auf v0.57.1, das das Netzwerk-Upgrade Polaris unterstützt. Frühere Versionen dieses Pakets bleiben bei einem festen Block stehen und kommen nie darüber hinaus, egal wie oft sie neu gestartet oder neu synchronisiert werden. Behebt außerdem einen Absturz, der den Start des Knotens nach einem unsauberen Herunterfahren verhindern konnte.',
    pl_PL:
      'Wymagana aktualizacja. Aktualizuje go-quai do wersji v0.57.1, która obsługuje aktualizację sieci Polaris. Wcześniejsze wersje tego pakietu zatrzymują synchronizację na stałym bloku i nigdy go nie przekraczają, niezależnie od tego, ile razy zostaną uruchomione ponownie lub zsynchronizowane od nowa. Naprawia też awarię, która mogła uniemożliwić uruchomienie węzła po nieprawidłowym zamknięciu.',
    fr_FR:
      "Mise à jour nécessaire. Met go-quai à jour vers la v0.57.1, qui prend en charge la mise à niveau réseau Polaris. Les versions précédentes de ce paquet cessent de se synchroniser à un bloc fixe et ne le dépassent jamais, quel que soit le nombre de redémarrages ou de resynchronisations. Corrige également un plantage qui pouvait empêcher le nœud de démarrer après un arrêt brutal.",
  },
  migrations: {
    up: async ({ effects }) => {},
    down: IMPOSSIBLE,
  },
})

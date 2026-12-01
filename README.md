# PROJECT SENTINEL

Laboratori SOC empresarial simulat amb eines de codi obert, desplegat sobre Proxmox. El projecte integra SIEM, intel·ligència d'amenaces, gestió d'incidents, automatització i monitoratge de xarxa.

## Objectius
- Construir una infraestructura empresarial segmentada i controlada.
- Centralitzar esdeveniments i alertes amb Wazuh.
- Investigar i gestionar incidents amb TheHive i Cortex.
- Gestionar indicadors de compromís amb MISP.
- Automatitzar respostes amb Shuffle.
- Simular activitat hostil de manera controlada amb Cowrie.
- Documentar les proves, resultats i procediments.

## Estructura del repositori

| Directori | Contingut |
|---|---|
| [00-DOCUMENTACIO](00-DOCUMENTACIO/) | Memòria, planificació i documentació general |
| [01-ARQUITECTURA](01-ARQUITECTURA/) | Topologia, xarxes, VLAN i diagrames |
| [02-INFRAESTRUCTURA](02-INFRAESTRUCTURA/) | Proxmox, màquines virtuals i sistemes base |
| [03-SERVEIS](03-SERVEIS/) | Instal·lació i configuració de les eines del SOC |
| [04-INTEGRACIO](04-INTEGRACIO/) | Integracions i fluxos entre serveis |
| [05-PROVES](05-PROVES/) | Escenaris, validacions i resultats |
| [06-EVIDENCIES](06-EVIDENCIES/) | Captures i evidències del projecte |
| [ANEXOS](ANEXOS/) | Scripts, fitxers auxiliars i material tècnic reutilitzable |

## Equip
Projecte desenvolupat per un equip de quatre integrants. El repartiment de tasques i responsabilitats es documentarà a `00-DOCUMENTACIO/`.

## Estat
Projecte en desenvolupament. La documentació s'actualitzarà a mesura que es despleguin i validin els components.

## Bones pràctiques
- No pujar contrasenyes, tokens, claus privades, certificats privats ni dades personals.
- Utilitzar fitxers `.env.example` amb valors ficticis; els `.env` reals no s'han de pujar.
- Documentar els requisits, les ordres executades i les proves de cada servei.
- Mantenir els scripts a `ANEXOS/scripts/` i referenciar-los des de la documentació.

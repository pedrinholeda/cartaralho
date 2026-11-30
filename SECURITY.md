# Política de segurança

## Como relatar uma vulnerabilidade

**Não abra issue pública.** Use a aba **Security** do repositório e clique em
**Report a vulnerability**.

Inclua:

- a descrição do problema;
- os passos para reproduzir;
- a versão ou o endereço afetado (app web, APK, release);
- um contorno ou mitigação, se você conhecer.

## O que acontece depois

1. Confirmamos o recebimento assim que possível.
2. Avaliamos e confirmamos o problema.
3. Mandamos atualizações sobre a correção.
4. Publicamos a correção ou o contorno.

Por favor, não divulgue a vulnerabilidade antes de a correção estar disponível.

## Limites conhecidos

O jogo não tem backend próprio: as regras da partida rodam no app e o Firestore guarda a
sala. Endurecer as regras do Firestore e esconder a mão dos outros jogadores estão na
fase 5 do [roadmap](docs/ROADMAP.md).

# Textos e idiomas (i18n)

Todo texto que a jogadora vê sai dos arquivos ARB desta pasta, gerados em
Dart pelo `flutter gen-l10n` (configurado em `l10n.yaml` na raiz). O
português é o idioma-fonte.

| Arquivo | Conteúdo |
| --- | --- |
| `app_pt.arb` | **template**: textos em português + metadados (`@chave`) |
| `app_en.arb` | traduções em inglês (só as chaves, sem metadados) |
| `app_es.arb` | traduções em espanhol (só as chaves, sem metadados) |
| `app_localizations*.dart` | **gerados**, não edite à mão |
| `l10n.dart` | acesso aos textos: `context.l10n` e `tr` |

## Adicionar um texto

1. Acrescente a chave em `app_pt.arb` (com `@chave` se precisar de
   descrição ou placeholders) e a mesma chave em `app_en.arb` e `app_es.arb`.
2. Rode `flutter gen-l10n` (o `flutter run`/`build` também gera, por causa
   do `generate: true` no `pubspec.yaml`).
3. Use no código:
   - em widgets: `context.l10n.minhaChave` — o widget é reconstruído
     quando o idioma muda;
   - sem `BuildContext` (domínio, componentes do Flame): `tr.minhaChave`.

```json
"shopMissing": "Faltam {amount} C",
"@shopMissing": {
  "description": "Créditos que faltam para comprar o item.",
  "placeholders": {"amount": {"type": "int"}}
},
"rewardLeft": "{count, plural, =1{1 restante} other{{count} restantes}}",
"@rewardLeft": {"placeholders": {"count": {"type": "int"}}}
```

Regras:
- Chaves em lowerCamelCase, começando pela área: `chip…`, `relic…`,
  `event…`, `enemy…`, `menu…`, `shopScreen…`, `manual…`, `settings…`.
  Textos repetidos em várias telas usam `common…` (`commonBack`…).
- Nunca concatene textos: use placeholders e, quando o texto muda com o
  número, `plural`.
- O inglês não pode ficar mais comprido que o português: a fonte é pixel e
  as caixas têm largura fixa.
- Glossário: carta → card, Energia → Energy, Créditos (C) → Credits (C),
  relíquia → relic, run → run.

## Conteúdo com id (cartas, relíquias, inimigos, eventos)

As definições `const` guardam só o `id`; `name`/`description` são getters
que procuram o texto pelo id num `switch` (por exemplo `chipName(id)`).
Uma carta nova precisa das chaves no ARB **e** de uma linha nesse
`switch`; sem ela, o jogo mostra o id.

## Adicionar um idioma

1. Copie `app_en.arb` para `app_<código>.arb` (por exemplo `app_fr.arb`),
   troque o `@@locale` e traduza.
2. Acrescente o idioma ao enum `GameLanguage` em
   `lib/game/settings.dart`, com o nome dele no próprio idioma. A tela de
   configurações mostra todos os valores do enum.

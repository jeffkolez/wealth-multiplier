# Naval Wealth Review

An [Agent Skill](https://agentskills.io) that runs a business, an offer or a half-formed idea through Naval Ravikant's [How to Get Rich](https://nav.al/rich). It either validates the idea or tells you exactly what to change. Coach mode works the idea out of you, one question at a time.

```bash
npx skills add jeffkolez/naval-wealth-review
```

Other ways to install are [below](#install).

## How it works

Naval's model multiplies: specific knowledge × leverage × judgment × accountability × value to society, compounded over time. A zero anywhere zeroes the lot. So the skill doesn't average scores. It rates eight lenses from 0 to 3, finds the smallest multiplier, and starts every fix there.

1. Wealth or wages
2. Demand: something people want and can't yet get
3. Specific knowledge
4. Accountability
5. Leverage: labor, capital, code, media
6. Judgment and iteration
7. Authenticity and competition
8. Compounding and long-term games

Every review opens with Naval's own three-part test. Is it authentic to you? What scales it? Who owns the upside?

| Verdict | Meaning |
|---|---|
| **Validated** | Structurally sound. Rare. |
| **Refine** | The structure can work. Specific parts need to change. Most ideas land here. |
| **Rethink** | The model can't produce wealth as designed. A verdict on the model, not the person. |
| **Too early to call** | Too many unknowns to grade. Switches to coaching. |

Refinements are changes to the business, not virtues. Each one names the lens it lifts and a test you can run in two to four weeks.

The skill also asks what "rich" means to you. A calm practice that buys back your time isn't held to a venture-scale bar.

## Modes

| Mode | When |
|---|---|
| **Review** | The default. Hand it an idea or a running business. |
| **Coach** | You're choosing what to build, you're stuck, or the idea is too thin to grade. |
| **Quick take** | Verdict, binding constraint and top three fixes. No table. |
| **Compare** | Two or more ideas. Picks the one whose weak spot is cheapest to fix. |

See [examples/review.md](examples/review.md) and [examples/coaching.md](examples/coaching.md).

## Install

### Claude (web and desktop)

1. Download `naval-wealth-review.zip` from the [latest release](https://github.com/jeffkolez/naval-wealth-review/releases/latest).
2. In Claude, open **Customize > Skills** and upload the zip.

On Team and Enterprise plans, an owner has to enable skills for the organization first.

### Claude Code

Install it as a plugin:

```bash
claude plugin marketplace add jeffkolez/naval-wealth-review
claude plugin install naval-wealth-review@jeffkolez
```

Or copy the skill in by hand:

```bash
git clone https://github.com/jeffkolez/naval-wealth-review
cp -r naval-wealth-review/skills/naval-wealth-review ~/.claude/skills/
```

### Other agents

Install with [skills.sh](https://skills.sh):

```bash
npx skills add jeffkolez/naval-wealth-review
```

The skill follows the [Agent Skills specification](https://agentskills.io/specification), so any compatible agent can also load `skills/naval-wealth-review/` directly.

## Usage

Describe the idea. You don't need to name the skill.

- "Run my newsletter business through Naval."
- "Am I just selling my time here?" (paste the offer)
- "Coach me on what to build. I've spent ten years in commercial HVAC."
- "Quick take: productized SEO audits for dentists."
- "Compare these three side projects."

## Repo layout

```
.claude-plugin/
  icon.png              # listing icon
  marketplace.json      # lets Claude Code install from this repo
  plugin.json           # plugin metadata and version
skills/
  naval-wealth-review/
    SKILL.md            # the skill
examples/               # sample review and coaching session
scripts/package.sh      # builds the zip for claude.ai
.github/workflows/      # attaches the zip to each tagged release
```

Don't run `npx skills add` inside this repo. It replaces `skills/naval-wealth-review/` with a symlink, which breaks the plugin.

## Releasing

1. Bump `version` in `.claude-plugin/plugin.json`. Claude Code users stay on the old version until it changes.
2. Tag and push:

   ```bash
   git tag v1.0.1
   git push --tags
   ```

The workflow builds the zip and attaches it to the release. Run `scripts/package.sh` to build it locally.

## Credits

Built on Naval Ravikant's [How to Get Rich](https://nav.al/rich). The skill paraphrases and applies its ideas. It doesn't reproduce the essay, so read the original. This project is not affiliated with or endorsed by Naval Ravikant.

## License

[MIT](LICENSE)

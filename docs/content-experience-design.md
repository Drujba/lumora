# Lumora Content Experience Design

Product design for Lumora's three content pillars — Sleep Stories, Sleep Learning,
and Night Brief — and the personalization/recommendation system that ties them
together. This is a product/UX/architecture design document, not an
implementation spec; it precedes and informs the Flutter/backend build-out.

## Where this design pushes back on the original brief

1. **Stories / Learning / News are not three destinations.** Giving each pillar
   its own tab or home section recreates the "browse a library and decide"
   problem that makes Calm and Headspace feel like homework at 11pm. Lumora's
   pitch is *we choose for you*. One ranked, blended feed; pillars become a
   browse mode inside Discover, not a navigational split.
2. **The onboarding list in the original brief is too long.** Interests +
   subjects + relaxation goals + sleep habits + duration + narrator + ambience
   + learning interests + news interests + language + content style is 10+
   decisions before the user has felt any value — a conversion killer. Split
   into a 90-second minimum viable onboarding plus progressive profiling.
3. **"Users should almost never type prompts" directly conflicts with the
   Compose screen already shipped**, which leans on free-text as the primary
   input. That was the right call for a different framing ("tell me what to
   generate"); it's wrong for this vision. Recommend demoting free-text to a
   secondary/power-user path inside Discover, with one-tap recommendation as
   the default on Home.
4. **Completion rate is the wrong success metric — possibly actively
   misleading.** A user falling asleep at minute 12 of a 30-minute story is
   the product working. Optimizing recommendations toward "content people
   finish" would push toward shorter, more stimulating content — the opposite
   of the mission. See the personalization section for the actual signal to
   use instead.
5. **Duration shouldn't be four equal buttons every time.** At 11:47pm nobody
   wants to think about 15 vs. 60 minutes. Default hard from context (bedtime,
   time-of-night); let override be secondary.

## 1. User Journey

The core loop is a wind-down ritual, not a content-browsing session. Two
distinct modes exist and should be designed differently:

- **Night mode** (~90% of sessions): low cognitive load, one hand, screen dim,
  eyes half-closed. Goal: tap once, be asleep in under 20 seconds of
  decision-making.
- **Curation mode** (~10%, usually daytime): the user is deliberately
  exploring, planning tomorrow night, adjusting preferences. Goal: real depth
  and control here — this is where Compose/customization lives.

Journey for the core (night) loop:

1. **Trigger** — a gentle bedtime notification ("Ready to wind down?") at the
   user's stated bedtime, or habitual app-open.
2. **Arrival** — Home shows exactly one hero recommendation above the fold,
   full-bleed, one Play button. Everything else is secondary, below the fold.
3. **Zero-friction start** — tapping Play uses the user's default
   duration/narrator/ambience. No modal, no form.
4. **Transition to calm** — UI dims further, chrome recedes, playback starts
   within ~5 seconds (see §7, §10 for why this is achievable with AI
   generation).
5. **Drift off** — sleep timer fades audio and stops. No sound, no vibration,
   no "are you still there?" prompts.
6. **Next day, quietly** — the app remembers: "Continue Learning: The History
   of Rome, Episode 2" waiting tomorrow night. No streak-shaming push
   notifications, just continuity, waiting.

## 2. Information Architecture

Keep the existing 4-tab shell (Home / Library / Discover / Profile) — don't
add tabs per pillar.

```
Home        → one ranked, blended feed (all 3 pillars mixed by relevance)
Library     → Continue (in progress), Downloaded, Favorited, History
Discover    → Browse by pillar (Stories / Learning / News) and by topic/mood
              — deliberate exploration and Compose-style customization live
              here
Profile     → Personalization profile, narrator/ambience defaults,
              subscription, settings
```

Night Brief is time-boxed, not a library the user browses endlessly — it's
dated content (§9), so it appears as a single daily card, not a scrollable
news feed. Resist the urge to make it feel like a news app.

## 3. Navigation Flow

```
Splash → Onboarding (first run only) → Guest-first Home
                                          │
                                          ├─ (optional) Auth for sync/premium
                                          │
Home ─► Content Preview ─► [collapsed customization] ─► Generate ─► Player
  │            ▲
  └─ Discover ─┘ (browse by pillar/topic, same preview screen)
```

**Guest-first, not auth-first.** Nobody wants to create an account at 11pm to
hear a story. Let people play immediately; prompt sign-in only when they try
to save/sync or hit a free-tier limit. (This is a bigger change than it
sounds — the current app gates almost everything behind auth, worth its own
implementation pass.)

The **Content Preview** screen is shared across all entry points (Home
recommendation, Discover browse, "Surprise Me"). It shows title, a one-line
description, and a *collapsed* "Customize" disclosure (duration/narrator/
style/ambience) pre-filled with the user's defaults. Most sessions: tap Play,
never open Customize.

**Generation progress** is not a spinner — see §7 for the actual UX (title +
cover appear instantly, ambience starts playing immediately, narration
streams in).

## 4. Onboarding Flow

**Phase 1 — Minimum Viable Onboarding (~90 seconds, ends with playable
content in hand):**

1. **Welcome** — one calm screen, brand promise in one sentence, no form.
2. **"What brings you here tonight?"** — single-select: *Trouble sleeping /
   Want to relax / Want to learn something new / Like to unwind with the
   day's news / A bit of everything.* Sets initial pillar-weighting for the
   whole feed — cheap to ask, high signal.
3. **Pick what interests you** — a visual grid of ~20 topic chips (Ancient
   History, Space, Nature, Psychology, Philosophy, Ocean, Dinosaurs, AI...),
   multi-select, minimum 3. The single highest-value signal in the flow.
4. **Meet your narrator** — 3–4 voice cards, each with a real ~6-second audio
   preview, pick a favorite. Deserves a real screen with real audio, not a
   text list — voice is the single biggest driver of whether narration feels
   premium or robotic, and the one onboarding decision users can *feel*
   immediately.
5. **When do you usually wind down?** — a single time picker; becomes both
   the default reminder time and the signal for duration defaults later.
6. **Notification permission** — framed as "We'll gently remind you at
   [7:30pm]," not a generic system prompt.
7. **Done → immediately generate one tailored piece of content** and land on
   it, ready to play. Never end onboarding on an empty home screen.

**Phase 2 — Progressive profiling** (spread across the first 1–2 weeks,
contextual, never a form dump):

- After first Learning session: "More like this, or something totally
  different tonight?" (calibrates exploration weight)
- After 3rd session: optional one-question "What's your ideal story length
  most nights?"
- First time opening Night Brief: category picker (World/Tech/Science/etc.),
  10 seconds, shown only when the feature is first touched
- Settings always allow full manual editing of everything (duration,
  narrator, ambience, language, categories) for the curation-mode power user

## 5. Personalization System

**Explicit profile** (from onboarding + settings, editable anytime): interest
tags (weighted), narrator, default ambience, default duration, language,
bedtime, pillar affinity (story/learning/news mix), news categories, content
style (relaxing/educational/storytelling/meditative).

**Implicit signals** (this is where standard engagement metrics get it
wrong):

| Signal | What it means | How it's used |
|---|---|---|
| Uninterrupted playback past ~70% of typical fall-asleep window, then no interaction | Strong success signal ("it worked") | Reinforce this topic/narrator/duration combo |
| Manually skipped/closed within first 2 minutes | Negative signal | Down-weight topic or narrator |
| Replayed the same piece multiple nights | Strong affinity | Surface more of that specific sub-topic, consider a series |
| Favorited / downloaded | Explicit strong positive | Heavily weight |
| Time-of-night patterns | e.g. always shorter durations after midnight | Adjust default duration suggestion dynamically |
| Learning series completion pace | e.g. ~1 episode every 2 nights | Drives "Continue Learning" cadence |

The profile is stored as both a structured record (tags + weights) **and** a
content embedding vector, so recommendation and anti-repetition (§10) can use
semantic similarity, not just tag matching.

## 6. Recommendation Engine

**Cold start** (day 1, no behavior data): purely rule-based from the explicit
onboarding profile — pillar weighting × interest tags × time-of-night
duration heuristic.

**Warm state** (after ~5–10 sessions): blend in implicit signals — a simple
weighted-score model is enough at launch, no need for a real ML ranker until
there's meaningful data volume:

```
score = w1 · explicit_interest_match
      + w2 · implicit_affinity (success-signal weighted, not completion-weighted)
      + w3 · recency_penalty (avoid repeats — decays over ~2 weeks)
      + w4 · time_of_day_fit
      + w5 · exploration_bonus (deliberately injected, see below)
```

**Exploration slot:** roughly 1 in 5 recommendations should be a deliberate
stretch pick outside the user's established interests (Spotify Discover
Weekly logic). Without this, the feed calcifies into "10 more Ancient Greece
stories" within two weeks.

**Home feed rows** (priority order — show 3–4 per session, not a wall of
carousels):

- **Tonight** (the one hero pick — always present, always singular)
- **Continue** (in-progress story/episode — only if one exists)
- **Because you like [topic]**
- **New for you** (exploration)
- **This Week's Night Brief** (dated card, not a feed)

## 7. Sleep Story Flow

Entry points: Home hero, Discover browse, and a dedicated **"Surprise Me"**
action — generates something great from the profile with zero configuration.
Make this a genuinely prominent, branded action, not a buried option — it's
the clearest embodiment of "we never make you choose," and something neither
Calm nor Headspace can credibly offer with pre-recorded, finite libraries.

Flow: tap → Preview screen (title, one-line hook, collapsed customize) →
Play →

**Progressive generation** (critical for the "asleep in 20 seconds" goal):

1. Title + cover + short description generate first (~1–2s, text-only, cheap
   and fast) and display immediately.
2. Ambience track starts playing immediately — the user is already relaxing
   while narration is still generating.
3. Narration is streamed/chunked so playback can begin on the first chunk
   rather than waiting for the full audio file.
4. If generation fails or is slow, fall back to a cached template variant
   (§10) rather than showing an error at bedtime — a person half-asleep
   should basically never see a retry button.

## 8. Sleep Learning Flow

Structure Learning content as **short series**, not one-shot episodes — "The
History of Rome" becomes a 3–5 night arc. This is a genuine, non-manipulative
retention mechanic: it gives a legitimate reason to return tomorrow
("Continue Learning" row), the way a documentary series or podcast does. Each
episode ends with a soft, calm hook ("Tomorrow: how Rome's roads changed the
world") rather than a cliffhanger — sleep content shouldn't create urgency,
but continuity is still a strong pull.

Same generation/preview/player mechanics as Stories, with one addition:
because this is educational, factual accuracy matters more — see §17 on
grounding.

## 9. Night Brief Flow

The most differentiated feature in the whole product — worth protecting from
feature creep into "just another news app."

- Generated once daily, **shared across users with the same category
  selection** (not regenerated per-user) — both a cost control and a product
  decision: reinforces the "daily edition" ritual feel, like a single day's
  newspaper rather than an infinite scroll.
- Delivered as a single dated card, not a doomscroll-able list: "Tonight's
  Brief — July 24."
- Fixed structure, enforced by the prompt architecture, not just requested:
  *Good evening intro → 5–10 stories, each 2–3 calm sentences → positive
  closing → goodnight message.*
- **Tone enforcement is a pipeline, not a prompt hope:** raw news →
  summarization pass → a dedicated "calm rewrite" pass with explicit
  banned-pattern checks (no casualty counts, no alarmist verbs, no clickbait
  framing) → a lightweight classifier/rule-based validator that can
  reject/re-run before it ever reaches a user. One sensational headline
  slipping through at bedtime breaks the entire premise of the feature.
- Requires a real news data source (licensed API/aggregator) feeding the
  pipeline — an external dependency to scope early, since content quality
  here is existential to the feature's trust.

## 10. AI Prompt Architecture

**Modular structure**, not one giant prompt per content type:

- **System block per pillar** (Story / Learning / News) — voice, pacing
  rules, output schema, hard safety constraints.
- **Reusable instruction blocks**, composed per request:
  - *Calm Pacing* — sentence length, no cliffhangers, gentle resolution,
    slows toward the end
  - *Sleep-Safe Content Filter* — no violence/jump-scares/distressing
    content, explicit banned themes list
  - *Educational Simplification* — reading level, analogy-first
    explanations, no unexplained jargon
  - *News Tone Rewriting* — per §9
  - *Continuity Block* — injects a short structured "memory" of what this
    user covered recently ("last night: pyramids of Giza; tonight, go inside
    them") so content feels like it's building on itself rather than
    resetting every session
- **Variables**: topic, duration → target word count, narrator style,
  language, age-appropriateness, personalization notes, anti-repetition
  context.

**Anti-repetition**: store a rolling embedding fingerprint of each user's
last ~20 pieces of content; before finalizing a new generation, check cosine
similarity against recent history — if too similar, re-roll with an adjusted
prompt or force a different sub-topic angle.

**Caching strategy** — the architectural decision that most affects cost and
speed: don't generate 100% fresh content per user per session. Maintain a
**seed library** of pre-generated, quality-reviewed canonical episodes per
popular topic/style/language combination, and personalize *on top* of the
cached base (swap narrator, adjust length via trim/extend, insert light
personalization) rather than regenerating the whole script from scratch every
time. Reserve full fresh generation for long-tail/unusual requests and
periodic freshness rotation. This is the difference between affordable-and-
fast and expensive-and-slow at scale.

**Multilingual**: generate natively in the target language rather than
translating English output — translation flattens narrative voice and
pacing. Maintain separate prompt tuning per language since "calm pacing"
differs across languages.

**Quality control**: cheap automated post-generation validators (word count
in range, banned-word scan, reading-level check) as a first gate; a more
expensive self-critique LLM pass is only worth it for the cached seed-library
content, not every personalized remix.

## 11. Database Design (conceptual)

Extending the existing Supabase/Postgres schema:

- `personalization_profiles` — explicit tags/weights, narrator, ambience,
  duration, language, bedtime, pillar affinity
- `interests` — topic taxonomy (hierarchical: e.g. History > Ancient Egypt)
- `user_interest_weights` — many-to-many, decaying weights
- `content_items` — type (story/learning/news), script, audio_url, duration,
  language, narrator_id, ambience_id, tags, is_seed_template,
  generation_params, embedding
- `content_series` — Learning arcs (season/episode ordering)
- `user_content_history` — plays, position, favorited, downloaded, and a
  computed `fell_asleep_signal` (heuristic, not literal)
- `narrators` — voice catalog, TTS provider voice id, sample audio url
- `ambience_tracks` — catalog + audio asset refs
- `news_editions` — one row per (date, category-set), shared across matching
  users — **not** per-user
- `generation_jobs` — async job queue/status for the progressive-generation
  pipeline
- `content_embeddings` — vector store for anti-repetition + similarity-based
  recommendation

## 12. Backend Architecture

```
Flutter client
   │
   ├─ Personalization/Recommendation service — computes ranked home feed
   ├─ Generation orchestrator — manages the prompt pipeline, streams
   │    progressive results (title → ambience-ready → narration chunks),
   │    talks to LLM + TTS providers
   ├─ Content library service — seed-library templates, search, series
   ├─ News ingestion service — scheduled job: pulls source news once daily,
   │    runs it through the calm-rewrite pipeline, produces shared editions
   └─ Audio pipeline — TTS generation, background-ambience mixing, encode,
        store in Supabase Storage / CDN
```

Given the current stack (Supabase + OpenAI + ElevenLabs), the main gap is
**async job orchestration** — generation is currently a single blocking call
from the client. This needs a proper job-queue pattern (Supabase Edge
Functions + a jobs table, with realtime subscription so the client gets
progressive updates) so the client can show title+cover instantly while
narration streams in behind it, rather than one long blocking wait.

## 13. API Design (conceptual)

```
GET  /home-feed                          → ranked, blended recommendations
POST /content/generate {type, params}    → { job_id }
GET  /jobs/{id}                          → status + progressive results
GET  /content/{id}
POST /content/{id}/interaction           → { played_seconds, completed, favorited }
GET  /news/today                         → personalized view of shared daily edition
GET  /narrators
GET  /ambiences
POST /profile/onboarding
PATCH /profile
```

## 14. Subscription Opportunities

- **Free**: capped generations/day, shorter max duration (e.g. 20 min), one
  narrator, no downloads, Night Brief with limited categories.
- **Premium**: unlimited generation, full narrator catalog, all durations,
  offline downloads, full Night Brief personalization, priority generation
  (less queueing), family profiles.
- **One-time "Topic Packs"**: curated premium collections (e.g. a licensed
  "Museum of Natural History" pack) as a non-subscription upsell for
  superfans — a lever Calm/Headspace don't really use.
- **Gift subscriptions** ("give someone a calmer night") — low-friction viral
  mechanic, especially around holidays.

## 15. Gamification — handle with real caution

Standard engagement gamification (streaks with loss-aversion, badges,
leaderboards) is actively at odds with a sleep product's promise —
Duolingo-style "don't break your streak!" pressure creates the exact anxiety
this app exists to remove. Design explicitly against that pattern:

- **Calm Streak** framed positively ("7 calm nights this week"), no penalty
  language, no guilt-tripping at 11pm.
- **Learning Journey map** — visual progress through a series, celebrates
  completion, not frequency.
- **Curiosity unlocks** — exploring new topics gently reveals related
  categories ("You've explored Ancient Egypt — Ancient Greece is calling"),
  framed as discovery, not a locked-content dark pattern.
- **Personal reflection log** (optional, private) — "what you learned this
  week," a gentle recap, never shared/social by default.

Explicitly avoid: streak freezes-as-anxiety-management (the freeze itself
implies the streak was ever a threat), public leaderboards, notifications
about other users' activity.

## 16. Future Roadmap

- **V1**: three pillars unified in one feed, personalization + progressive
  profiling, subscription, seed-library + generation hybrid.
- **V2**: family/kids profiles with age-gated content, Apple Watch
  complication / widget for "tonight's pick," HealthKit sleep-tracking
  correlation (did this story correlate with better sleep?), CarPlay support
  (extends Learning beyond bedtime into commutes without diluting the
  brand).
- **V3**: adaptive real-time pacing (slow toward silence based on detected
  stillness via phone/watch sensors), serialized multi-week "epics,"
  community-requested/voted topics, licensed content partnerships (museums,
  universities, science institutions) for premium packs.

## 17. Product Risks

- **Onboarding fatigue** if the full question list from the original brief
  ships as-is → mitigated by progressive profiling (§4).
- **Generation latency breaking the "asleep in 20 seconds" promise** →
  mitigated by progressive streaming + seed-library caching (§7, §10).
- **Factual accuracy in Learning content** — LLMs confidently state wrong
  facts; a real credibility risk for an "educational" pillar. Needs
  lightweight grounding (retrieval against a vetted source set for factual
  topics) rather than pure free generation, especially for the seed library.
- **Tone failure in Night Brief** — a single sensational sentence slipping
  through breaks the entire feature's trust. Needs a real validation pass,
  not just a well-worded prompt.
- **Cost at scale** — per-user fresh LLM+TTS generation is expensive; the
  seed-library/remix architecture is load-bearing, not optional, at
  meaningful scale.
- **Repetition/staleness** — without anti-repetition from day one, the
  "infinite personalized content" promise degrades into "the same five
  stories" within weeks.
- **Voice quality perception** — long-form TTS narration is harder to get
  right than short clips; better to launch with fewer, genuinely excellent
  narrators than many mediocre ones.
- **News licensing** — sourcing real news content has real legal/licensing
  considerations to scope early, not late.

## 18. Recommendations to beat Calm/Headspace

1. **"We never make you choose" as the core brand promise** — lean into
   infinite personalized generation as the differentiator against fixed
   libraries; make "Surprise Me" a flagship action, not a hidden feature.
2. **Night Brief is the wedge feature** — neither competitor has anything
   like it. The single most ownable, press-worthy, word-of-mouth feature in
   this brief. Protect its calm-tone integrity ruthlessly; it's the trust
   anchor for the whole brand.
3. **Real narrator auditioning in onboarding** — most competitors bury voice
   choice; making it a genuine, felt decision on day one raises perceived
   quality immediately.
4. **Cross-night continuity/memory** — competitors' content has no memory of
   you. Content that references what you explored last night makes the app
   feel like a companion, not a library.
5. **Explicitly reject anxiety-driven gamification** — a stated design value,
   not just an omission; a real point of differentiation from the broader
   wellness-app category, which has quietly absorbed engagement-maximizing
   dark patterns.
6. **Guest-first, not auth-first** — remove friction between "I want to
   sleep" and "I'm listening."

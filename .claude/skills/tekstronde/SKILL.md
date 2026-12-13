---
name: tekstronde
description: Rewrite the copy of a website page (homepage, landing page, guide) with Jurgen, from questions to live, in all the site's languages. Use when Jurgen asks to rework the texts of a page ("de teksten", "de homepage", "kop is lelijk") for RoboRider, Sessie Guy, Schaduwboek or any other site of his. Source in Persoonlijke-hq; sync.sh copies it, never edit a copy.
---

# Tekstronde

Worked first on the RoboRider homepage (12-13 Dec 2026). Five phases, in this order. Talk Dutch, short; Jurgen reads on
his phone. The live rules of the repo's own CLAUDE.md always win over this skill.

## 1. Read before you ask
- Pull the real copy out of the page, including the i18n dictionary if the text is filled in by JavaScript
  (an HTML-only read shows empty headings).
- Check every claim on the page against the code and config, not against memory: prices and checkout, "coming soon"
  features that are already built (or the reverse), counts ("five languages"), numbers with no source
  ("9 out of 10"), empty proof (testimonial heading without quotes, "most popular" without customers).
- Note mistranslations: a key whose text in one language says something else than in the others.
- Never tell Jurgen something works ("de site kiest al de browsertaal") before you have seen it in the code
  that actually runs. On 13 Dec that claim was wrong and had to be taken back.

## 2. Grill (skill `grilling`)
Numbered questions with your recommended answer, the whole frontier per round. Facts you can look up are your job.
Usual first round:
1. Scope: this page only, or all pages / the app's texts too?
2. Audience: who reads this first?
3. Lead language and default language (these can differ: Dutch as source text, English as site default).
4. The one action a visitor must take (one button; the rest becomes a text link).
5. The facts you found in phase 1 that contradict each other.
6. Tone.
7. Proof: only what is true; remove empty testimonial blocks and unearned labels.
Second round: section order and what to cut (overlapping blocks), how a feature is named (describe what it does; avoid
"AI" for musicians), and the workflow (document first, then build).

## 3. Concept document
- One markdown file in the repo's `docs/` (`<page>-tekst-concept.md`), in the lead language, section by section.
- Mark with ✏️ what is new or changed, and say in italics what goes away.
- End with at most two small open questions, each with advice.
- Send it with SendUserFile (`display: render`). Commit it to the work branch.

## 4. The headline (expect several rounds)
- Offer 4-5 options grouped by tone (dry, calm, with a nod to the trade), with one recommendation and why.
- When he picks a direction, give variants of that direction, short to literal. Drop words he dislikes at once.
- A headline that sounds like a teacher ("goede voorbereiding") or a cartoon ("Nooit meer…!") is out.
- His final words are the headline. Translate them; do not improve them.

## 5. Build and live
- Write every language in the same round from the new source text, so the languages never drift apart.
- Verify that every language has every key the page uses (a small node script over the dictionary), that the page
  loads without errors, and that it opens in the agreed default language.
- Bump the cache version (service worker) if the site has one, run the repo's site check, then one light screenshot
  of the changed part on a phone (SendUserFile). Design screenshots only for a visible design change.
- Explain the change in words, ask "Mag dit live?" in the final message, and go live only after his yes, following the
  repo's own live rules (tests, live window, which workflow must reach `success`). Check the deploy run after the push.
- Small follow-up copy tweaks he dictates ("de Engelse kop wordt …") count as approved: apply, deploy, check, report.

## Afterwards
- Update the concept document with what was finally chosen.
- Offer the next page (guides, landing pages) as a new session with the agreements of this round in its prompt.

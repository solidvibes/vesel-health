# Day summary

**Status:** Built. Shown on Today as a card for yesterday. Not yet checked on the real phone.

> Yesterday's verdict — calm or stressful — and one thing to do next.

## Intent

Turn "something was off yesterday" into "here is what to do today," in the style of Garmin's end-of-day summary (decision `2026-11-04-stress-recalibration-and-daily-summary.md`).

## How it works

- Worked out on read from yesterday's lines and steps, never stored (`daySummary`, version 1).
- Shown as a card on Today, below the headline, only when yesterday's calm line is judged (inside or above its normal). Nil while learning or with no data.
- **Verdict:** "Yesterday was a calm day." when the calm line is inside its normal; "Yesterday was a stressful day." when above.
- **Recommendation:** first matching rule wins:

  | # | When | Recommendation |
  |---|---|---|
  | 1 | Calm line above normal | "Take it easy today — your body could use a break." |
  | 2 | Recovery below normal | "Keep today light — your recovery is still low." |
  | 3 | Sleep below normal | "Aim for bed around your usual time tonight." |
  | 4 | Steps under 5 000 | "You didn't move much — a walk today would be good." |
  | 5 | Everything inside, steps not low | "Everything looks good — keep it up." |

- The card fades while a read is in progress, like the headline.

## Do / Don't

- Don't store the summary; it can always be rebuilt from the day's lines and steps.
- Don't show it while any line it needs is still learning.
- Don't nag: it appears once each morning on Today, never as a notification.

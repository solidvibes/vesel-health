# Recalibrate stress to Garmin's bands and add a daily summary

**Date:** 2026-11-04
**Who decided:** mine

## Context

The owner: "this stress thing is very strange. It always, very often tells me I have high stress, even though I don't always [feel stressed]. It's a bar for high stress is very low. Like my Garmin does this very well. At the end of the day, it tells me if it was a high stress or low stress day, what kind of a day it was, and then it tells me what to do."

## Decision

1. **Recalibrate stress** (`stress` version 5): match Garmin's bands — calm below 51, moderate 51–75, high 76+ (was 34/67). Baseline becomes the median (50th percentile) of the previous 14 days instead of the 80th percentile, so a typical day reads as calm. Daily calm allowance floor raised from 15 to 30 minutes.

2. **Daily summary** (`daySummary` version 1): a card on Today shows yesterday's verdict ("Yesterday was a calm day." / "Yesterday was a stressful day.") and one recommendation picked by a fixed rule table: stressful day → take it easy; low recovery → keep it light; short sleep → earlier night; low steps (<5000) → a walk; all good → keep it up.

## Why

The previous thresholds compared each reading against the owner's best days (80th percentile), so normal days looked stressful. Garmin's fixed bands and median baseline make a typical day read as calm. The daily summary turns "something is off" into "here is what to do," which the owner explicitly asked for.

## Alternatives

Only raise the thresholds without changing the baseline (still compares against best days). Only add the summary without fixing calibration (summary would cry wolf). Full Garmin-style end-of-day notification (deferred; Today card is simpler and fits the morning pattern).

## What it means

Stress alerts fire less often. The Today screen shows a "Yesterday" card each morning with a verdict and one recommendation. Thresholds may need further tuning after real-world use.
